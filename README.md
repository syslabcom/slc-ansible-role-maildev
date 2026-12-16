Role Name
=========

This role is used to install and configure [MailDev](https://github.com/maildev/maildev).
The focus of the role is to provide a simple way to test emails in a development environment.
The role is focused on installing and configuring MailDev on the following platforms:

- [flyingcircus.io](https://flyingcircus.io) NixOS VMs
- Ubuntu VMs

Requirements
------------

On Ubuntu, use a release with a Node.js version compatible with MailDev 3.
The Molecule scenario uses Ubuntu 26.04 with Node.js 22.
Set `maildev_password` when using the default `admin` username. MailDev 3
requires a password when a web username is configured.

Role Variables
--------------

The available variables are stored in `defaults/main.yml`:

```shell
$ cat defaults/main.yml
---
# defaults file for slc_ansible_role_maildev
maildev_installation_folder: "{{ ansible_facts.env.HOME }}/.local/bin"
maildev_password:
maildev_username: admin
maildev_base_pathname:
maildev_smtp_port: 8025
```

Dependencies
------------

This module has no dependencies.

Example Playbook
----------------

```yaml
- name: Install Maildev
  hosts: localhost
  connection: local
  roles:
    - role: MailDev
  vars:
    - maildev_installation_folder: "{{ ansible_facts.env.HOME }}/.local/bin"
    - maildev_password: "{{ vault_maildev_password }}"
```

Include this role with ansible-galaxy:

```shell
$ cat requirements.yml
roles:
  - name: MailDev
    src: https://github.com/syslabcom/slc-ansible-role-maildev
    version: main
```

Then run `ansible-galaxy install -r requirements.yml`.

Testing
-------

Run `make test`.
The Makefile uses `.python-version` to create a virtual environment and installs the dependencies
from `requirements.txt` using the versions pinned in `constraints.txt`.

Molecule tests the default and custom installation paths in separate privileged
Ubuntu containers so systemd can start the MailDev user service. It checks
idempotence and waits for an SMTP greeting from each installation.

License
-------

[BSD-3-Clause](https://opensource.org/licenses/BSD-3-Clause)

Author Information
------------------

[Syslab.com](https://syslab.com).
