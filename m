From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.textfsm: refactor
Date: Tue, 30 Sep 2025 15:10:56 +0000
Message-ID: <409566.c3352672059@nixpkgs.nixlore.dev>
In-Reply-To: <409566@nixpkgs.nixlore.dev>
References: <409566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409566#issuecomment-3352672059
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409566`
Commit: `f653b5749ecfddfcf59ffd6700d15d80604db917`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist

  :white_check_mark: 80 packages built:

- ansible (ansible_2_19, python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_19.dist, python313Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- ansible_2_18
- ansible_2_18.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.netmiko
- python312Packages.netmiko.dist
- python312Packages.ntc-templates
- python312Packages.ntc-templates.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.ttp
- python312Packages.ttp.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netmiko
- python313Packages.netmiko.dist
- python313Packages.ntc-templates
- python313Packages.ntc-templates.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)

---

Error logs: `x86_64-linux`

python312Packages.ansible-runner
<pre>  /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/pty.py:95: DeprecationWarning: This process (pid=321) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

test/integration/test___main__.py::test_cmdline_playbook
test/integration/test___main__.py::test_cmdline_cmdline_override
test/integration/test_config.py::test_default_ansible_callback
test/integration/test_config.py::test_custom_stdout_callback_via_host_environ
test/integration/test_config.py::test_custom_stdout_callback_via_envvars
  /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/pty.py:95: DeprecationWarning: This process (pid=305) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

test/integration/test_main.py::test_role_start
test/integration/test_main.py::test_playbook_start
  /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=321) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_transmit_worker_process.py::TestStreamingUsage::test_keepalive_setting[1] - assert 5 &lt; 5
===== 1 failed, 2032 passed, 56 skipped, 352 warnings in 127.97s (0:02:07) =====</pre>
