From: "emacsen" <emacsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pyinfra
Date: Tue, 22 Oct 2024 22:22:20 +0000
Message-ID: <350559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350559
X-GitHub-Login: emacsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pyinfra*
2. See nacl isn't included
3. Feel sad

### Build log

building '/nix/store/pvj0v4bn18j9xbm7xk1pj6987q1wlcxk-python3.12-pyinfra-3.1.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/0avksh00p165d1d0n05qmmvygccmvifd-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/words.txt
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
* Getting build dependencies for wheel...
running egg_info
creating pyinfra.egg-info
writing pyinfra.egg-info/PKG-INFO
writing dependency_links to pyinfra.egg-info/dependency_links.txt
writing entry points to pyinfra.egg-info/entry_points.txt
writing requirements to pyinfra.egg-info/requires.txt
writing top-level names to pyinfra.egg-info/top_level.txt
writing manifest file 'pyinfra.egg-info/SOURCES.txt'
reading manifest file 'pyinfra.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.md'
writing manifest file 'pyinfra.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/pyinfra
copying pyinfra/context.py -> build/lib/pyinfra
copying pyinfra/version.py -> build/lib/pyinfra
copying pyinfra/progress.py -> build/lib/pyinfra
copying pyinfra/local.py -> build/lib/pyinfra
copying pyinfra/__main__.py -> build/lib/pyinfra
copying pyinfra/__init__.py -> build/lib/pyinfra
creating build/lib/pyinfra_cli
copying pyinfra_cli/util.py -> build/lib/pyinfra_cli
copying pyinfra_cli/prints.py -> build/lib/pyinfra_cli
copying pyinfra_cli/log.py -> build/lib/pyinfra_cli
copying pyinfra_cli/virtualenv.py -> build/lib/pyinfra_cli
copying pyinfra_cli/main.py -> build/lib/pyinfra_cli
copying pyinfra_cli/__main__.py -> build/lib/pyinfra_cli
copying pyinfra_cli/__init__.py -> build/lib/pyinfra_cli
copying pyinfra_cli/exceptions.py -> build/lib/pyinfra_cli
copying pyinfra_cli/inventory.py -> build/lib/pyinfra_cli
copying pyinfra_cli/commands.py -> build/lib/pyinfra_cli
creating build/lib/pyinfra/connectors
copying pyinfra/connectors/util.py -> build/lib/pyinfra/connectors
copying pyinfra/connectors/local.py -> build/lib/pyinfra/connectors
copying pyinfra/connectors/__init__.py -> build/lib/pyinfra/connectors
copying pyinfra/connectors/base.py -> build/lib/pyinfra/connectors
copying pyinfra/connectors/chroot.py -> build/lib/pyinfra/connectors
copying pyinfra/connectors/ssh_util.py -> build/lib/pyinfra/connectors
copying pyinfra/connectors/ssh.py -> build/lib/pyinfra/connectors
copying pyinfra/connectors/dockerssh.py -> build/lib/pyinfra/connectors
copying pyinfra/connectors/terraform.py -> build/lib/pyinfra/connectors
copying pyinfra/connectors/docker.py -> build/lib/pyinfra/connectors
copying pyinfra/connectors/vagrant.py -> build/lib/pyinfra/connectors
creating build/lib/pyinfra/operations
copying pyinfra/operations/pkg.py -> build/lib/pyinfra/operations
copying pyinfra/operations/zypper.py -> build/lib/pyinfra/operations
copying pyinfra/operations/runit.py -> build/lib/pyinfra/operations
copying pyinfra/operations/launchd.py -> build/lib/pyinfra/operations
copying pyinfra/operations/pacman.py -> build/lib/pyinfra/operations
copying pyinfra/operations/xbps.py -> build/lib/pyinfra/operations
copying pyinfra/operations/pkgin.py -> build/lib/pyinfra/operations
copying pyinfra/operations/vzctl.py -> build/lib/pyinfra/operations
copying pyinfra/operations/server.py -> build/lib/pyinfra/operations
copying pyinfra/operations/brew.py -> build/lib/pyinfra/operations
copying pyinfra/operations/iptables.py -> build/lib/pyinfra/operations
copying pyinfra/operations/python.py -> build/lib/pyinfra/operations
copying pyinfra/operations/selinux.py -> build/lib/pyinfra/operations
copying pyinfra/operations/postgres.py -> build/lib/pyinfra/operations
copying pyinfra/operations/upstart.py -> build/lib/pyinfra/operations
copying pyinfra/operations/pip.py -> build/lib/pyinfra/operations
copying pyinfra/operations/__init__.py -> build/lib/pyinfra/operations
copying pyinfra/operations/yum.py -> build/lib/pyinfra/operations
copying pyinfra/operations/git.py -> build/lib/pyinfra/operations
copying pyinfra/operations/files.py -> build/lib/pyinfra/operations
copying pyinfra/operations/snap.py -> build/lib/pyinfra/operations
copying pyinfra/operations/puppet.py -> build/lib/pyinfra/operations
copying pyinfra/operations/gem.py -> build/lib/pyinfra/operations
copying pyinfra/operations/choco.py -> build/lib/pyinfra/operations
copying pyinfra/operations/openrc.py -> build/lib/pyinfra/operations
copying pyinfra/operations/dnf.py -> build/lib/pyinfra/operations
copying pyinfra/operations/zfs.py -> build/lib/pyinfra/operations
copying pyinfra/operations/ssh.py -> build/lib/pyinfra/operations
copying pyinfra/operations/lxd.py -> build/lib/pyinfra/operations
copying pyinfra/operations/cargo.py -> build/lib/pyinfra/operations
copying pyinfra/operations/apk.py -> build/lib/pyinfra/operations
copying pyinfra/operations/postgresql.py -> build/lib/pyinfra/operations
copying pyinfra/operations/docker.py -> build/lib/pyinfra/operations
copying pyinfra/operations/mysql.py -> build/lib/pyinfra/operations
copying pyinfra/operations/npm.py -> build/lib/pyinfra/operations
copying pyinfra/operations/sysvinit.py -> build/lib/pyinfra/operations
copying pyinfra/operations/apt.py -> build/lib/pyinfra/operations
copying pyinfra/operations/bsdinit.py -> build/lib/pyinfra/operations
copying pyinfra/operations/systemd.py -> build/lib/pyinfra/operations
copying pyinfra/operations/flatpak.py -> build/lib/pyinfra/operations
creating build/lib/pyinfra/facts
copying pyinfra/facts/pkg.py -> build/lib/pyinfra/facts
copying pyinfra/facts/zypper.py -> build/lib/pyinfra/facts
copying pyinfra/facts/runit.py -> build/lib/pyinfra/facts
copying pyinfra/facts/launchd.py -> build/lib/pyinfra/facts
copying pyinfra/facts/gpg.py -> build/lib/pyinfra/facts
copying pyinfra/facts/rpm.py -> build/lib/pyinfra/facts
copying pyinfra/facts/pacman.py -> build/lib/pyinfra/facts
copying pyinfra/facts/xbps.py -> build/lib/pyinfra/facts
copying pyinfra/facts/pkgin.py -> build/lib/pyinfra/facts
copying pyinfra/facts/vzctl.py -> build/lib/pyinfra/facts
copying pyinfra/facts/server.py -> build/lib/pyinfra/facts
copying pyinfra/facts/brew.py -> build/lib/pyinfra/facts
copying pyinfra/facts/iptables.py -> build/lib/pyinfra/facts
copying pyinfra/facts/selinux.py -> build/lib/pyinfra/facts
copying pyinfra/facts/postgres.py -> build/lib/pyinfra/facts
copying pyinfra/facts/upstart.py -> build/lib/pyinfra/facts
copying pyinfra/facts/pip.py -> build/lib/pyinfra/facts
copying pyinfra/facts/__init__.py -> build/lib/pyinfra/facts
copying pyinfra/facts/yum.py -> build/lib/pyinfra/facts
copying pyinfra/facts/git.py -> build/lib/pyinfra/facts
copying pyinfra/facts/files.py -> build/lib/pyinfra/facts
copying pyinfra/facts/snap.py -> build/lib/pyinfra/facts
copying pyinfra/facts/gem.py -> build/lib/pyinfra/facts
copying pyinfra/facts/choco.py -> build/lib/pyinfra/facts
copying pyinfra/facts/openrc.py -> build/lib/pyinfra/facts
copying pyinfra/facts/dnf.py -> build/lib/pyinfra/facts
copying pyinfra/facts/zfs.py -> build/lib/pyinfra/facts
copying pyinfra/facts/hardware.py -> build/lib/pyinfra/facts
copying pyinfra/facts/lxd.py -> build/lib/pyinfra/facts
copying pyinfra/facts/cargo.py -> build/lib/pyinfra/facts
copying pyinfra/facts/apk.py -> build/lib/pyinfra/facts
copying pyinfra/facts/deb.py -> build/lib/pyinfra/facts
copying pyinfra/facts/postgresql.py -> build/lib/pyinfra/facts
copying pyinfra/facts/docker.py -> build/lib/pyinfra/facts
copying pyinfra/facts/mysql.py -> build/lib/pyinfra/facts
copying pyinfra/facts/npm.py -> build/lib/pyinfra/facts
copying pyinfra/facts/sysvinit.py -> build/lib/pyinfra/facts
copying pyinfra/facts/apt.py -> build/lib/pyinfra/facts
copying pyinfra/facts/bsdinit.py -> build/lib/pyinfra/facts
copying pyinfra/facts/systemd.py -> build/lib/pyinfra/facts
copying pyinfra/facts/flatpak.py -> build/lib/pyinfra/facts
creating build/lib/pyinfra/api
copying pyinfra/api/operation.py -> build/lib/pyinfra/api
copying pyinfra/api/state.py -> build/lib/pyinfra/api
copying pyinfra/api/util.py -> build/lib/pyinfra/api
copying pyinfra/api/deploy.py -> build/lib/pyinfra/api
copying pyinfra/api/connect.py -> build/lib/pyinfra/api
copying pyinfra/api/host.py -> build/lib/pyinfra/api
copying pyinfra/api/operations.py -> build/lib/pyinfra/api
copying pyinfra/api/__init__.py -> build/lib/pyinfra/api
copying pyinfra/api/arguments.py -> build/lib/pyinfra/api
copying pyinfra/api/exceptions.py -> build/lib/pyinfra/api
copying pyinfra/api/inventory.py -> build/lib/pyinfra/api
copying pyinfra/api/connectors.py -> build/lib/pyinfra/api
copying pyinfra/api/command.py -> build/lib/pyinfra/api
copying pyinfra/api/facts.py -> build/lib/pyinfra/api
copying pyinfra/api/arguments_typed.py -> build/lib/pyinfra/api
copying pyinfra/api/config.py -> build/lib/pyinfra/api
creating build/lib/pyinfra/connectors/sshuserclient
copying pyinfra/connectors/sshuserclient/client.py -> build/lib/pyinfra/connectors/sshuserclient
copying pyinfra/connectors/sshuserclient/__init__.py -> build/lib/pyinfra/connectors/sshuserclient
copying pyinfra/connectors/sshuserclient/config.py -> build/lib/pyinfra/connectors/sshuserclient
creating build/lib/pyinfra/operations/util
copying pyinfra/operations/util/packaging.py -> build/lib/pyinfra/operations/util
copying pyinfra/operations/util/__init__.py -> build/lib/pyinfra/operations/util
copying pyinfra/operations/util/files.py -> build/lib/pyinfra/operations/util
copying pyinfra/operations/util/docker.py -> build/lib/pyinfra/operations/util
copying pyinfra/operations/util/service.py -> build/lib/pyinfra/operations/util
creating build/lib/pyinfra/facts/util
copying pyinfra/facts/util/packaging.py -> build/lib/pyinfra/facts/util
copying pyinfra/facts/util/databases.py -> build/lib/pyinfra/facts/util
copying pyinfra/facts/util/__init__.py -> build/lib/pyinfra/facts/util
copying pyinfra/facts/util/win_files.py -> build/lib/pyinfra/facts/util
creating build/lib/tests
creating build/lib/tests/test_api
copying tests/test_api/test_api_inventory.py -> build/lib/tests/test_api
copying tests/test_api/test_api_host.py -> build/lib/tests/test_api
copying tests/test_api/test_api_command.py -> build/lib/tests/test_api
copying tests/test_api/test_api_arguments.py -> build/lib/tests/test_api
copying tests/test_api/test_api_facts.py -> build/lib/tests/test_api
copying tests/test_api/__init__.py -> build/lib/tests/test_api
copying tests/test_api/test_api_util.py -> build/lib/tests/test_api
copying tests/test_api/test_api_operations.py -> build/lib/tests/test_api
copying tests/test_api/test_api_config.py -> build/lib/tests/test_api
copying tests/test_api/test_api_deploys.py -> build/lib/tests/test_api
copying tests/test_api/test_api.py -> build/lib/tests/test_api
creating build/lib/tests/test_cli
copying tests/test_cli/test_cli_deploy.py -> build/lib/tests/test_cli
copying tests/test_cli/test_context_objects.py -> build/lib/tests/test_cli
copying tests/test_cli/util.py -> build/lib/tests/test_cli
copying tests/test_cli/__init__.py -> build/lib/tests/test_cli
copying tests/test_cli/test_cli_exceptions.py -> build/lib/tests/test_cli
copying tests/test_cli/test_cli_util.py -> build/lib/tests/test_cli
copying tests/test_cli/test_cli_inventory.py -> build/lib/tests/test_cli
copying tests/test_cli/test_cli.py -> build/lib/tests/test_cli
creating build/lib/tests/test_connectors
copying tests/test_connectors/test_chroot.py -> build/lib/tests/test_connectors
copying tests/test_connectors/test_vagrant.py -> build/lib/tests/test_connectors
copying tests/test_connectors/test_docker.py -> build/lib/tests/test_connectors
copying tests/test_connectors/test_util.py -> build/lib/tests/test_connectors
copying tests/test_connectors/test_local.py -> build/lib/tests/test_connectors
copying tests/test_connectors/test_ssh.py -> build/lib/tests/test_connectors
copying tests/test_connectors/__init__.py -> build/lib/tests/test_connectors
copying tests/test_connectors/test_terraform.py -> build/lib/tests/test_connectors
copying tests/test_connectors/test_dockerssh.py -> build/lib/tests/test_connectors
copying tests/test_connectors/test_sshuserclient.py -> build/lib/tests/test_connectors
running egg_info
writing pyinfra.egg-info/PKG-INFO
writing dependency_links to pyinfra.egg-info/dependency_links.txt
writing entry points to pyinfra.egg-info/entry_points.txt
writing requirements to pyinfra.egg-info/requires.txt
writing top-level names to pyinfra.egg-info/top_level.txt
reading manifest file 'pyinfra.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.md'
writing manifest file 'pyinfra.egg-info/SOURCES.txt'
copying pyinfra/py.typed -> build/lib/pyinfra
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/pyinfra
creating build/bdist.linux-x86_64/wheel/pyinfra/connectors
copying build/lib/pyinfra/connectors/util.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors
creating build/bdist.linux-x86_64/wheel/pyinfra/connectors/sshuserclient
copying build/lib/pyinfra/connectors/sshuserclient/client.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors/sshuserclient
copying build/lib/pyinfra/connectors/sshuserclient/__init__.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors/sshuserclient
copying build/lib/pyinfra/connectors/sshuserclient/config.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors/sshuserclient
copying build/lib/pyinfra/connectors/local.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors
copying build/lib/pyinfra/connectors/__init__.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors
copying build/lib/pyinfra/connectors/base.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors
copying build/lib/pyinfra/connectors/chroot.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors
copying build/lib/pyinfra/connectors/ssh_util.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors
copying build/lib/pyinfra/connectors/ssh.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors
copying build/lib/pyinfra/connectors/dockerssh.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors
copying build/lib/pyinfra/connectors/terraform.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors
copying build/lib/pyinfra/connectors/docker.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors
copying build/lib/pyinfra/connectors/vagrant.py -> build/bdist.linux-x86_64/wheel/pyinfra/connectors
creating build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/pkg.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/zypper.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/runit.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/launchd.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/pacman.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/xbps.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/pkgin.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/vzctl.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/server.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/brew.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/iptables.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/python.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/selinux.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/postgres.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/upstart.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/pip.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
creating build/bdist.linux-x86_64/wheel/pyinfra/operations/util
copying build/lib/pyinfra/operations/util/packaging.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations/util
copying build/lib/pyinfra/operations/util/__init__.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations/util
copying build/lib/pyinfra/operations/util/files.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations/util
copying build/lib/pyinfra/operations/util/docker.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations/util
copying build/lib/pyinfra/operations/util/service.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations/util
copying build/lib/pyinfra/operations/__init__.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/yum.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/git.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/files.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/snap.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/puppet.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/gem.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/choco.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/openrc.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/dnf.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/zfs.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/ssh.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/lxd.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/cargo.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/apk.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/postgresql.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/docker.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/mysql.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/npm.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/sysvinit.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/apt.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/bsdinit.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/systemd.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/operations/flatpak.py -> build/bdist.linux-x86_64/wheel/pyinfra/operations
copying build/lib/pyinfra/context.py -> build/bdist.linux-x86_64/wheel/pyinfra
copying build/lib/pyinfra/py.typed -> build/bdist.linux-x86_64/wheel/pyinfra
copying build/lib/pyinfra/version.py -> build/bdist.linux-x86_64/wheel/pyinfra
creating build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/pkg.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/zypper.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/runit.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/launchd.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/gpg.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/rpm.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/pacman.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/xbps.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/pkgin.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/vzctl.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/server.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/brew.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/iptables.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/selinux.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/postgres.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/upstart.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/pip.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
creating build/bdist.linux-x86_64/wheel/pyinfra/facts/util
copying build/lib/pyinfra/facts/util/packaging.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts/util
copying build/lib/pyinfra/facts/util/databases.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts/util
copying build/lib/pyinfra/facts/util/__init__.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts/util
copying build/lib/pyinfra/facts/util/win_files.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts/util
copying build/lib/pyinfra/facts/__init__.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/yum.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/git.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/files.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/snap.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/gem.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/choco.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/openrc.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/dnf.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/zfs.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/hardware.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/lxd.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/cargo.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/apk.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/deb.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/postgresql.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/docker.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/mysql.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/npm.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/sysvinit.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/apt.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/bsdinit.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/systemd.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/facts/flatpak.py -> build/bdist.linux-x86_64/wheel/pyinfra/facts
copying build/lib/pyinfra/progress.py -> build/bdist.linux-x86_64/wheel/pyinfra
copying build/lib/pyinfra/local.py -> build/bdist.linux-x86_64/wheel/pyinfra
copying build/lib/pyinfra/__main__.py -> build/bdist.linux-x86_64/wheel/pyinfra
copying build/lib/pyinfra/__init__.py -> build/bdist.linux-x86_64/wheel/pyinfra
creating build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/operation.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/state.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/util.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/deploy.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/connect.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/host.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/operations.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/__init__.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/arguments.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/exceptions.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/inventory.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/connectors.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/command.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/facts.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/arguments_typed.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
copying build/lib/pyinfra/api/config.py -> build/bdist.linux-x86_64/wheel/pyinfra/api
creating build/bdist.linux-x86_64/wheel/pyinfra_cli
copying build/lib/pyinfra_cli/util.py -> build/bdist.linux-x86_64/wheel/pyinfra_cli
copying build/lib/pyinfra_cli/prints.py -> build/bdist.linux-x86_64/wheel/pyinfra_cli
copying build/lib/pyinfra_cli/log.py -> build/bdist.linux-x86_64/wheel/pyinfra_cli
copying build/lib/pyinfra_cli/virtualenv.py -> build/bdist.linux-x86_64/wheel/pyinfra_cli
copying build/lib/pyinfra_cli/main.py -> build/bdist.linux-x86_64/wheel/pyinfra_cli
copying build/lib/pyinfra_cli/__main__.py -> build/bdist.linux-x86_64/wheel/pyinfra_cli
copying build/lib/pyinfra_cli/__init__.py -> build/bdist.linux-x86_64/wheel/pyinfra_cli
copying build/lib/pyinfra_cli/exceptions.py -> build/bdist.linux-x86_64/wheel/pyinfra_cli
copying build/lib/pyinfra_cli/inventory.py -> build/bdist.linux-x86_64/wheel/pyinfra_cli
copying build/lib/pyinfra_cli/commands.py -> build/bdist.linux-x86_64/wheel/pyinfra_cli
creating build/bdist.linux-x86_64/wheel/tests
creating build/bdist.linux-x86_64/wheel/tests/test_api
copying build/lib/tests/test_api/test_api_inventory.py -> build/bdist.linux-x86_64/wheel/tests/test_api
copying build/lib/tests/test_api/test_api_host.py -> build/bdist.linux-x86_64/wheel/tests/test_api
copying build/lib/tests/test_api/test_api_command.py -> build/bdist.linux-x86_64/wheel/tests/test_api
copying build/lib/tests/test_api/test_api_arguments.py -> build/bdist.linux-x86_64/wheel/tests/test_api
copying build/lib/tests/test_api/test_api_facts.py -> build/bdist.linux-x86_64/wheel/tests/test_api
copying build/lib/tests/test_api/__init__.py -> build/bdist.linux-x86_64/wheel/tests/test_api
copying build/lib/tests/test_api/test_api_util.py -> build/bdist.linux-x86_64/wheel/tests/test_api
copying build/lib/tests/test_api/test_api_operations.py -> build/bdist.linux-x86_64/wheel/tests/test_api
copying build/lib/tests/test_api/test_api_config.py -> build/bdist.linux-x86_64/wheel/tests/test_api
copying build/lib/tests/test_api/test_api_deploys.py -> build/bdist.linux-x86_64/wheel/tests/test_api
copying build/lib/tests/test_api/test_api.py -> build/bdist.linux-x86_64/wheel/tests/test_api
creating build/bdist.linux-x86_64/wheel/tests/test_cli
copying build/lib/tests/test_cli/test_cli_deploy.py -> build/bdist.linux-x86_64/wheel/tests/test_cli
copying build/lib/tests/test_cli/test_context_objects.py -> build/bdist.linux-x86_64/wheel/tests/test_cli
copying build/lib/tests/test_cli/util.py -> build/bdist.linux-x86_64/wheel/tests/test_cli
copying build/lib/tests/test_cli/__init__.py -> build/bdist.linux-x86_64/wheel/tests/test_cli
copying build/lib/tests/test_cli/test_cli_exceptions.py -> build/bdist.linux-x86_64/wheel/tests/test_cli
copying build/lib/tests/test_cli/test_cli_util.py -> build/bdist.linux-x86_64/wheel/tests/test_cli
copying build/lib/tests/test_cli/test_cli_inventory.py -> build/bdist.linux-x86_64/wheel/tests/test_cli
copying build/lib/tests/test_cli/test_cli.py -> build/bdist.linux-x86_64/wheel/tests/test_cli
creating build/bdist.linux-x86_64/wheel/tests/test_connectors
copying build/lib/tests/test_connectors/test_chroot.py -> build/bdist.linux-x86_64/wheel/tests/test_connectors
copying build/lib/tests/test_connectors/test_vagrant.py -> build/bdist.linux-x86_64/wheel/tests/test_connectors
copying build/lib/tests/test_connectors/test_docker.py -> build/bdist.linux-x86_64/wheel/tests/test_connectors
copying build/lib/tests/test_connectors/test_util.py -> build/bdist.linux-x86_64/wheel/tests/test_connectors
copying build/lib/tests/test_connectors/test_local.py -> build/bdist.linux-x86_64/wheel/tests/test_connectors
copying build/lib/tests/test_connectors/test_ssh.py -> build/bdist.linux-x86_64/wheel/tests/test_connectors
copying build/lib/tests/test_connectors/__init__.py -> build/bdist.linux-x86_64/wheel/tests/test_connectors
copying build/lib/tests/test_connectors/test_terraform.py -> build/bdist.linux-x86_64/wheel/tests/test_connectors
copying build/lib/tests/test_connectors/test_dockerssh.py -> build/bdist.linux-x86_64/wheel/tests/test_connectors
copying build/lib/tests/test_connectors/test_sshuserclient.py -> build/bdist.linux-x86_64/wheel/tests/test_connectors
running install_egg_info
Copying pyinfra.egg-info to build/bdist.linux-x86_64/wheel/pyinfra-3.1.1-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/pyinfra-3.1.1.dist-info/WHEEL
creating '/build/source/dist/.tmp-kr3u8hm_/pyinfra-3.1.1-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'pyinfra/__init__.py'
adding 'pyinfra/__main__.py'
adding 'pyinfra/context.py'
adding 'pyinfra/local.py'
adding 'pyinfra/progress.py'
adding 'pyinfra/py.typed'
adding 'pyinfra/version.py'
adding 'pyinfra/api/__init__.py'
adding 'pyinfra/api/arguments.py'
adding 'pyinfra/api/arguments_typed.py'
adding 'pyinfra/api/command.py'
adding 'pyinfra/api/config.py'
adding 'pyinfra/api/connect.py'
adding 'pyinfra/api/connectors.py'
adding 'pyinfra/api/deploy.py'
adding 'pyinfra/api/exceptions.py'
adding 'pyinfra/api/facts.py'
adding 'pyinfra/api/host.py'
adding 'pyinfra/api/inventory.py'
adding 'pyinfra/api/operation.py'
adding 'pyinfra/api/operations.py'
adding 'pyinfra/api/state.py'
adding 'pyinfra/api/util.py'
adding 'pyinfra/connectors/__init__.py'
adding 'pyinfra/connectors/base.py'
adding 'pyinfra/connectors/chroot.py'
adding 'pyinfra/connectors/docker.py'
adding 'pyinfra/connectors/dockerssh.py'
adding 'pyinfra/connectors/local.py'
adding 'pyinfra/connectors/ssh.py'
adding 'pyinfra/connectors/ssh_util.py'
adding 'pyinfra/connectors/terraform.py'
adding 'pyinfra/connectors/util.py'
adding 'pyinfra/connectors/vagrant.py'
adding 'pyinfra/connectors/sshuserclient/__init__.py'
adding 'pyinfra/connectors/sshuserclient/client.py'
adding 'pyinfra/connectors/sshuserclient/config.py'
adding 'pyinfra/facts/__init__.py'
adding 'pyinfra/facts/apk.py'
adding 'pyinfra/facts/apt.py'
adding 'pyinfra/facts/brew.py'
adding 'pyinfra/facts/bsdinit.py'
adding 'pyinfra/facts/cargo.py'
adding 'pyinfra/facts/choco.py'
adding 'pyinfra/facts/deb.py'
adding 'pyinfra/facts/dnf.py'
adding 'pyinfra/facts/docker.py'
adding 'pyinfra/facts/files.py'
adding 'pyinfra/facts/flatpak.py'
adding 'pyinfra/facts/gem.py'
adding 'pyinfra/facts/git.py'
adding 'pyinfra/facts/gpg.py'
adding 'pyinfra/facts/hardware.py'
adding 'pyinfra/facts/iptables.py'
adding 'pyinfra/facts/launchd.py'
adding 'pyinfra/facts/lxd.py'
adding 'pyinfra/facts/mysql.py'
adding 'pyinfra/facts/npm.py'
adding 'pyinfra/facts/openrc.py'
adding 'pyinfra/facts/pacman.py'
adding 'pyinfra/facts/pip.py'
adding 'pyinfra/facts/pkg.py'
adding 'pyinfra/facts/pkgin.py'
adding 'pyinfra/facts/postgres.py'
adding 'pyinfra/facts/postgresql.py'
adding 'pyinfra/facts/rpm.py'
adding 'pyinfra/facts/runit.py'
adding 'pyinfra/facts/selinux.py'
adding 'pyinfra/facts/server.py'
adding 'pyinfra/facts/snap.py'
adding 'pyinfra/facts/systemd.py'
adding 'pyinfra/facts/sysvinit.py'
adding 'pyinfra/facts/upstart.py'
adding 'pyinfra/facts/vzctl.py'
adding 'pyinfra/facts/xbps.py'
adding 'pyinfra/facts/yum.py'
adding 'pyinfra/facts/zfs.py'
adding 'pyinfra/facts/zypper.py'
adding 'pyinfra/facts/util/__init__.py'
adding 'pyinfra/facts/util/databases.py'
adding 'pyinfra/facts/util/packaging.py'
adding 'pyinfra/facts/util/win_files.py'
adding 'pyinfra/operations/__init__.py'
adding 'pyinfra/operations/apk.py'
adding 'pyinfra/operations/apt.py'
adding 'pyinfra/operations/brew.py'
adding 'pyinfra/operations/bsdinit.py'
adding 'pyinfra/operations/cargo.py'
adding 'pyinfra/operations/choco.py'
adding 'pyinfra/operations/dnf.py'
adding 'pyinfra/operations/docker.py'
adding 'pyinfra/operations/files.py'
adding 'pyinfra/operations/flatpak.py'
adding 'pyinfra/operations/gem.py'
adding 'pyinfra/operations/git.py'
adding 'pyinfra/operations/iptables.py'
adding 'pyinfra/operations/launchd.py'
adding 'pyinfra/operations/lxd.py'
adding 'pyinfra/operations/mysql.py'
adding 'pyinfra/operations/npm.py'
adding 'pyinfra/operations/openrc.py'
adding 'pyinfra/operations/pacman.py'
adding 'pyinfra/operations/pip.py'
adding 'pyinfra/operations/pkg.py'
adding 'pyinfra/operations/pkgin.py'
adding 'pyinfra/operations/postgres.py'
adding 'pyinfra/operations/postgresql.py'
adding 'pyinfra/operations/puppet.py'
adding 'pyinfra/operations/python.py'
adding 'pyinfra/operations/runit.py'
adding 'pyinfra/operations/selinux.py'
adding 'pyinfra/operations/server.py'
adding 'pyinfra/operations/snap.py'
adding 'pyinfra/operations/ssh.py'
adding 'pyinfra/operations/systemd.py'
adding 'pyinfra/operations/sysvinit.py'
adding 'pyinfra/operations/upstart.py'
adding 'pyinfra/operations/vzctl.py'
adding 'pyinfra/operations/xbps.py'
adding 'pyinfra/operations/yum.py'
adding 'pyinfra/operations/zfs.py'
adding 'pyinfra/operations/zypper.py'
adding 'pyinfra/operations/util/__init__.py'
adding 'pyinfra/operations/util/docker.py'
adding 'pyinfra/operations/util/files.py'
adding 'pyinfra/operations/util/packaging.py'
adding 'pyinfra/operations/util/service.py'
adding 'pyinfra_cli/__init__.py'
adding 'pyinfra_cli/__main__.py'
adding 'pyinfra_cli/commands.py'
adding 'pyinfra_cli/exceptions.py'
adding 'pyinfra_cli/inventory.py'
adding 'pyinfra_cli/log.py'
adding 'pyinfra_cli/main.py'
adding 'pyinfra_cli/prints.py'
adding 'pyinfra_cli/util.py'
adding 'pyinfra_cli/virtualenv.py'
adding 'tests/test_api/__init__.py'
adding 'tests/test_api/test_api.py'
adding 'tests/test_api/test_api_arguments.py'
adding 'tests/test_api/test_api_command.py'
adding 'tests/test_api/test_api_config.py'
adding 'tests/test_api/test_api_deploys.py'
adding 'tests/test_api/test_api_facts.py'
adding 'tests/test_api/test_api_host.py'
adding 'tests/test_api/test_api_inventory.py'
adding 'tests/test_api/test_api_operations.py'
adding 'tests/test_api/test_api_util.py'
adding 'tests/test_cli/__init__.py'
adding 'tests/test_cli/test_cli.py'
adding 'tests/test_cli/test_cli_deploy.py'
adding 'tests/test_cli/test_cli_exceptions.py'
adding 'tests/test_cli/test_cli_inventory.py'
adding 'tests/test_cli/test_cli_util.py'
adding 'tests/test_cli/test_context_objects.py'
adding 'tests/test_cli/util.py'
adding 'tests/test_connectors/__init__.py'
adding 'tests/test_connectors/test_chroot.py'
adding 'tests/test_connectors/test_docker.py'
adding 'tests/test_connectors/test_dockerssh.py'
adding 'tests/test_connectors/test_local.py'
adding 'tests/test_connectors/test_ssh.py'
adding 'tests/test_connectors/test_sshuserclient.py'
adding 'tests/test_connectors/test_terraform.py'
adding 'tests/test_connectors/test_util.py'
adding 'tests/test_connectors/test_vagrant.py'
adding 'pyinfra-3.1.1.dist-info/LICENSE.md'
adding 'pyinfra-3.1.1.dist-info/METADATA'
adding 'pyinfra-3.1.1.dist-info/WHEEL'
adding 'pyinfra-3.1.1.dist-info/entry_points.txt'
adding 'pyinfra-3.1.1.dist-info/top_level.txt'
adding 'pyinfra-3.1.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built pyinfra-3.1.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyinfra-3.1.1-py2.py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed pyinfra-3.1.1-py2.py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1
checking for references to /build/ in /nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1...
patching script interpreter paths in /nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1
stripping (with command strip and flags -S -p) in  /nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1/lib /nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/dpc7nmm2hv8k83p4m59zlbcr1w3xz2jr-python3.12-pyinfra-3.1.1-dist
checking for references to /build/ in /nix/store/dpc7nmm2hv8k83p4m59zlbcr1w3xz2jr-python3.12-pyinfra-3.1.1-dist...
patching script interpreter paths in /nix/store/dpc7nmm2hv8k83p4m59zlbcr1w3xz2jr-python3.12-pyinfra-3.1.1-dist
Rewriting #!/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/bin/python3.12 to #!/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6
wrapping `/nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1/bin/pyinfra'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyinfra
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 995, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1/lib/python3.12/site-packages/pyinfra/__init__.py", line 21, in <module>
    init_base_classes()
  File "/nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1/lib/python3.12/site-packages/pyinfra/context.py", line 124, in init_base_classes
    from pyinfra.api import Config, Host, Inventory, State
  File "/nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1/lib/python3.12/site-packages/pyinfra/api/__init__.py", line 1, in <module>
    from .command import FileDownloadCommand  # noqa: F401 # pragma: no cover
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1/lib/python3.12/site-packages/pyinfra/api/command.py", line 13, in <module>
    from .arguments import ConnectorArguments
  File "/nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1/lib/python3.12/site-packages/pyinfra/api/arguments.py", line 23, in <module>
    from pyinfra.api.state import State
  File "/nix/store/icxp47cp2c2qlr0lgwjgn2zm5wrqdasx-python3.12-pyinfra-3.1.1/lib/python3.12/site-packages/pyinfra/api/state.py", line 11, in <module>
    from paramiko import PKey
  File "/nix/store/hdsahpv8zxkcgl16gmkkxnks1f0dv8xw-python3.12-paramiko-3.5.0/lib/python3.12/site-packages/paramiko/__init__.py", line 22, in <module>
    from paramiko.transport import (
  File "/nix/store/hdsahpv8zxkcgl16gmkkxnks1f0dv8xw-python3.12-paramiko-3.5.0/lib/python3.12/site-packages/paramiko/transport.py", line 99, in <module>
    from paramiko.ed25519key import Ed25519Key
  File "/nix/store/hdsahpv8zxkcgl16gmkkxnks1f0dv8xw-python3.12-paramiko-3.5.0/lib/python3.12/site-packages/paramiko/ed25519key.py", line 22, in <module>
    import nacl.signing
ModuleNotFoundError: No module named 'nacl'

### Notify maintainers

@totoroot

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-26-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/home/serge/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350559
