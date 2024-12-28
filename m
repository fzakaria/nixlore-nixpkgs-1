From: "Ittihadyya" <Ittihadyya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.12-magic-wormhole-0.17.0
Date: Sat, 28 Dec 2024 15:27:53 +0000
Message-ID: <368842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368842
X-GitHub-Login: Ittihadyya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build python3.12-magic-wormhole-0.17.0

## Build log

Build Log
```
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/rs28nqd7y3ysdkhvc1r3r294wnybdhrb-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/wormhole_complete.zsh
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
/nix/store/sfifx7g499n2xfvs5hzvw3mxinn0i17x-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py:261: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
running egg_info
creating src/magic_wormhole.egg-info
writing src/magic_wormhole.egg-info/PKG-INFO
writing dependency_links to src/magic_wormhole.egg-info/dependency_links.txt
writing entry points to src/magic_wormhole.egg-info/entry_points.txt
writing requirements to src/magic_wormhole.egg-info/requires.txt
writing top-level names to src/magic_wormhole.egg-info/top_level.txt
writing manifest file 'src/magic_wormhole.egg-info/SOURCES.txt'
reading manifest file 'src/magic_wormhole.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching '*.md' under directory 'docs'
adding license file 'LICENSE'
writing manifest file 'src/magic_wormhole.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/sfifx7g499n2xfvs5hzvw3mxinn0i17x-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py:261: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
running bdist_wheel
running build
running build_py
creating build/lib/wormhole
copying src/wormhole/__init__.py -> build/lib/wormhole
copying src/wormhole/__main__.py -> build/lib/wormhole
copying src/wormhole/_allocator.py -> build/lib/wormhole
copying src/wormhole/_boss.py -> build/lib/wormhole
copying src/wormhole/_code.py -> build/lib/wormhole
copying src/wormhole/_hints.py -> build/lib/wormhole
copying src/wormhole/_input.py -> build/lib/wormhole
copying src/wormhole/_interfaces.py -> build/lib/wormhole
copying src/wormhole/_key.py -> build/lib/wormhole
copying src/wormhole/_lister.py -> build/lib/wormhole
copying src/wormhole/_mailbox.py -> build/lib/wormhole
copying src/wormhole/_nameplate.py -> build/lib/wormhole
copying src/wormhole/_order.py -> build/lib/wormhole
copying src/wormhole/_receive.py -> build/lib/wormhole
copying src/wormhole/_rendezvous.py -> build/lib/wormhole
copying src/wormhole/_rlcompleter.py -> build/lib/wormhole
copying src/wormhole/_send.py -> build/lib/wormhole
copying src/wormhole/_terminator.py -> build/lib/wormhole
copying src/wormhole/_version.py -> build/lib/wormhole
copying src/wormhole/_wordlist.py -> build/lib/wormhole
copying src/wormhole/errors.py -> build/lib/wormhole
copying src/wormhole/eventual.py -> build/lib/wormhole
copying src/wormhole/journal.py -> build/lib/wormhole
copying src/wormhole/observer.py -> build/lib/wormhole
copying src/wormhole/timing.py -> build/lib/wormhole
copying src/wormhole/tor_manager.py -> build/lib/wormhole
copying src/wormhole/transit.py -> build/lib/wormhole
copying src/wormhole/util.py -> build/lib/wormhole
copying src/wormhole/wormhole.py -> build/lib/wormhole
copying src/wormhole/xfer_util.py -> build/lib/wormhole
copying src/wormhole/ipaddrs.py -> build/lib/wormhole
creating build/lib/wormhole/cli
copying src/wormhole/cli/__init__.py -> build/lib/wormhole/cli
copying src/wormhole/cli/cli.py -> build/lib/wormhole/cli
copying src/wormhole/cli/cmd_receive.py -> build/lib/wormhole/cli
copying src/wormhole/cli/cmd_send.py -> build/lib/wormhole/cli
copying src/wormhole/cli/cmd_ssh.py -> build/lib/wormhole/cli
copying src/wormhole/cli/public_relay.py -> build/lib/wormhole/cli
copying src/wormhole/cli/welcome.py -> build/lib/wormhole/cli
creating build/lib/wormhole/_dilation
copying src/wormhole/_dilation/__init__.py -> build/lib/wormhole/_dilation
copying src/wormhole/_dilation/_noise.py -> build/lib/wormhole/_dilation
copying src/wormhole/_dilation/connection.py -> build/lib/wormhole/_dilation
copying src/wormhole/_dilation/connector.py -> build/lib/wormhole/_dilation
copying src/wormhole/_dilation/encode.py -> build/lib/wormhole/_dilation
copying src/wormhole/_dilation/inbound.py -> build/lib/wormhole/_dilation
copying src/wormhole/_dilation/manager.py -> build/lib/wormhole/_dilation
copying src/wormhole/_dilation/outbound.py -> build/lib/wormhole/_dilation
copying src/wormhole/_dilation/roles.py -> build/lib/wormhole/_dilation
copying src/wormhole/_dilation/subchannel.py -> build/lib/wormhole/_dilation
creating build/lib/wormhole/test
copying src/wormhole/test/__init__.py -> build/lib/wormhole/test
copying src/wormhole/test/common.py -> build/lib/wormhole/test
copying src/wormhole/test/run_trial.py -> build/lib/wormhole/test
copying src/wormhole/test/test_args.py -> build/lib/wormhole/test
copying src/wormhole/test/test_cli.py -> build/lib/wormhole/test
copying src/wormhole/test/test_eventual.py -> build/lib/wormhole/test
copying src/wormhole/test/test_hints.py -> build/lib/wormhole/test
copying src/wormhole/test/test_hkdf.py -> build/lib/wormhole/test
copying src/wormhole/test/test_ipaddrs.py -> build/lib/wormhole/test
copying src/wormhole/test/test_journal.py -> build/lib/wormhole/test
copying src/wormhole/test/test_keys.py -> build/lib/wormhole/test
copying src/wormhole/test/test_machines.py -> build/lib/wormhole/test
copying src/wormhole/test/test_observer.py -> build/lib/wormhole/test
copying src/wormhole/test/test_rlcompleter.py -> build/lib/wormhole/test
copying src/wormhole/test/test_ssh.py -> build/lib/wormhole/test
copying src/wormhole/test/test_tor_manager.py -> build/lib/wormhole/test
copying src/wormhole/test/test_transit.py -> build/lib/wormhole/test
copying src/wormhole/test/test_util.py -> build/lib/wormhole/test
copying src/wormhole/test/test_util_attrs_zope.py -> build/lib/wormhole/test
copying src/wormhole/test/test_wordlist.py -> build/lib/wormhole/test
copying src/wormhole/test/test_wormhole.py -> build/lib/wormhole/test
copying src/wormhole/test/test_xfer_util.py -> build/lib/wormhole/test
creating build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/__init__.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/common.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_connect.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_connection.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_connector.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_encoding.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_endpoints.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_framer.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_full.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_inbound.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_manager.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_outbound.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_parse.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_record.py -> build/lib/wormhole/test/dilate
copying src/wormhole/test/dilate/test_subchannel.py -> build/lib/wormhole/test/dilate
UPDATING build/lib/wormhole/_version.py
set build/lib/wormhole/_version.py to '0.17.0'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/wormhole
copying build/lib/wormhole/__init__.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/__main__.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_allocator.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_boss.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_code.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_hints.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_input.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_interfaces.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_key.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_lister.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_mailbox.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_nameplate.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_order.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_receive.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_rendezvous.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_rlcompleter.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_send.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_terminator.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_version.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/_wordlist.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/errors.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/eventual.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/journal.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/observer.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/timing.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/tor_manager.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/transit.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/util.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/wormhole.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/xfer_util.py -> build/bdist.linux-x86_64/wheel/./wormhole
copying build/lib/wormhole/ipaddrs.py -> build/bdist.linux-x86_64/wheel/./wormhole
creating build/bdist.linux-x86_64/wheel/wormhole/cli
copying build/lib/wormhole/cli/__init__.py -> build/bdist.linux-x86_64/wheel/./wormhole/cli
copying build/lib/wormhole/cli/cli.py -> build/bdist.linux-x86_64/wheel/./wormhole/cli
copying build/lib/wormhole/cli/cmd_receive.py -> build/bdist.linux-x86_64/wheel/./wormhole/cli
copying build/lib/wormhole/cli/cmd_send.py -> build/bdist.linux-x86_64/wheel/./wormhole/cli
copying build/lib/wormhole/cli/cmd_ssh.py -> build/bdist.linux-x86_64/wheel/./wormhole/cli
copying build/lib/wormhole/cli/public_relay.py -> build/bdist.linux-x86_64/wheel/./wormhole/cli
copying build/lib/wormhole/cli/welcome.py -> build/bdist.linux-x86_64/wheel/./wormhole/cli
creating build/bdist.linux-x86_64/wheel/wormhole/_dilation
copying build/lib/wormhole/_dilation/__init__.py -> build/bdist.linux-x86_64/wheel/./wormhole/_dilation
copying build/lib/wormhole/_dilation/_noise.py -> build/bdist.linux-x86_64/wheel/./wormhole/_dilation
copying build/lib/wormhole/_dilation/connection.py -> build/bdist.linux-x86_64/wheel/./wormhole/_dilation
copying build/lib/wormhole/_dilation/connector.py -> build/bdist.linux-x86_64/wheel/./wormhole/_dilation
copying build/lib/wormhole/_dilation/encode.py -> build/bdist.linux-x86_64/wheel/./wormhole/_dilation
copying build/lib/wormhole/_dilation/inbound.py -> build/bdist.linux-x86_64/wheel/./wormhole/_dilation
copying build/lib/wormhole/_dilation/manager.py -> build/bdist.linux-x86_64/wheel/./wormhole/_dilation
copying build/lib/wormhole/_dilation/outbound.py -> build/bdist.linux-x86_64/wheel/./wormhole/_dilation
copying build/lib/wormhole/_dilation/roles.py -> build/bdist.linux-x86_64/wheel/./wormhole/_dilation
copying build/lib/wormhole/_dilation/subchannel.py -> build/bdist.linux-x86_64/wheel/./wormhole/_dilation
creating build/bdist.linux-x86_64/wheel/wormhole/test
copying build/lib/wormhole/test/__init__.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/common.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/run_trial.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_args.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_cli.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_eventual.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_hints.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_hkdf.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_ipaddrs.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_journal.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_keys.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_machines.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_observer.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_rlcompleter.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_ssh.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_tor_manager.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_transit.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_util.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_util_attrs_zope.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_wordlist.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_wormhole.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
copying build/lib/wormhole/test/test_xfer_util.py -> build/bdist.linux-x86_64/wheel/./wormhole/test
creating build/bdist.linux-x86_64/wheel/wormhole/test/dilate
copying build/lib/wormhole/test/dilate/__init__.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/common.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_connect.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_connection.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_connector.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_encoding.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_endpoints.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_framer.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_full.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_inbound.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_manager.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_outbound.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_parse.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_record.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
copying build/lib/wormhole/test/dilate/test_subchannel.py -> build/bdist.linux-x86_64/wheel/./wormhole/test/dilate
running install_data
creating build/bdist.linux-x86_64/wheel/magic_wormhole-0.17.0.data/data
copying wormhole_complete.bash -> build/bdist.linux-x86_64/wheel/magic_wormhole-0.17.0.data/data/.
copying wormhole_complete.zsh -> build/bdist.linux-x86_64/wheel/magic_wormhole-0.17.0.data/data/.
copying wormhole_complete.fish -> build/bdist.linux-x86_64/wheel/magic_wormhole-0.17.0.data/data/.
running install_egg_info
running egg_info
writing src/magic_wormhole.egg-info/PKG-INFO
writing dependency_links to src/magic_wormhole.egg-info/dependency_links.txt
writing entry points to src/magic_wormhole.egg-info/entry_points.txt
writing requirements to src/magic_wormhole.egg-info/requires.txt
writing top-level names to src/magic_wormhole.egg-info/top_level.txt
reading manifest file 'src/magic_wormhole.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching '*.md' under directory 'docs'
adding license file 'LICENSE'
writing manifest file 'src/magic_wormhole.egg-info/SOURCES.txt'
Copying src/magic_wormhole.egg-info to build/bdist.linux-x86_64/wheel/./magic_wormhole-0.17.0-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/magic_wormhole-0.17.0.dist-info/WHEEL
creating '/build/source/dist/.tmp-q3ux_9g6/magic_wormhole-0.17.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'magic_wormhole-0.17.0.data/data/wormhole_complete.bash'
adding 'magic_wormhole-0.17.0.data/data/wormhole_complete.fish'
adding 'magic_wormhole-0.17.0.data/data/wormhole_complete.zsh'
adding 'wormhole/__init__.py'
adding 'wormhole/__main__.py'
adding 'wormhole/_allocator.py'
adding 'wormhole/_boss.py'
adding 'wormhole/_code.py'
adding 'wormhole/_hints.py'
adding 'wormhole/_input.py'
adding 'wormhole/_interfaces.py'
adding 'wormhole/_key.py'
adding 'wormhole/_lister.py'
adding 'wormhole/_mailbox.py'
adding 'wormhole/_nameplate.py'
adding 'wormhole/_order.py'
adding 'wormhole/_receive.py'
adding 'wormhole/_rendezvous.py'
adding 'wormhole/_rlcompleter.py'
adding 'wormhole/_send.py'
adding 'wormhole/_terminator.py'
adding 'wormhole/_version.py'
adding 'wormhole/_wordlist.py'
adding 'wormhole/errors.py'
adding 'wormhole/eventual.py'
adding 'wormhole/ipaddrs.py'
adding 'wormhole/journal.py'
adding 'wormhole/observer.py'
adding 'wormhole/timing.py'
adding 'wormhole/tor_manager.py'
adding 'wormhole/transit.py'
adding 'wormhole/util.py'
adding 'wormhole/wormhole.py'
adding 'wormhole/xfer_util.py'
adding 'wormhole/_dilation/__init__.py'
adding 'wormhole/_dilation/_noise.py'
adding 'wormhole/_dilation/connection.py'
adding 'wormhole/_dilation/connector.py'
adding 'wormhole/_dilation/encode.py'
adding 'wormhole/_dilation/inbound.py'
adding 'wormhole/_dilation/manager.py'
adding 'wormhole/_dilation/outbound.py'
adding 'wormhole/_dilation/roles.py'
adding 'wormhole/_dilation/subchannel.py'
adding 'wormhole/cli/__init__.py'
adding 'wormhole/cli/cli.py'
adding 'wormhole/cli/cmd_receive.py'
adding 'wormhole/cli/cmd_send.py'
adding 'wormhole/cli/cmd_ssh.py'
adding 'wormhole/cli/public_relay.py'
adding 'wormhole/cli/welcome.py'
adding 'wormhole/test/__init__.py'
adding 'wormhole/test/common.py'
adding 'wormhole/test/run_trial.py'
adding 'wormhole/test/test_args.py'
adding 'wormhole/test/test_cli.py'
adding 'wormhole/test/test_eventual.py'
adding 'wormhole/test/test_hints.py'
adding 'wormhole/test/test_hkdf.py'
adding 'wormhole/test/test_ipaddrs.py'
adding 'wormhole/test/test_journal.py'
adding 'wormhole/test/test_keys.py'
adding 'wormhole/test/test_machines.py'
adding 'wormhole/test/test_observer.py'
adding 'wormhole/test/test_rlcompleter.py'
adding 'wormhole/test/test_ssh.py'
adding 'wormhole/test/test_tor_manager.py'
adding 'wormhole/test/test_transit.py'
adding 'wormhole/test/test_util.py'
adding 'wormhole/test/test_util_attrs_zope.py'
adding 'wormhole/test/test_wordlist.py'
adding 'wormhole/test/test_wormhole.py'
adding 'wormhole/test/test_xfer_util.py'
adding 'wormhole/test/dilate/__init__.py'
adding 'wormhole/test/dilate/common.py'
adding 'wormhole/test/dilate/test_connect.py'
adding 'wormhole/test/dilate/test_connection.py'
adding 'wormhole/test/dilate/test_connector.py'
adding 'wormhole/test/dilate/test_encoding.py'
adding 'wormhole/test/dilate/test_endpoints.py'
adding 'wormhole/test/dilate/test_framer.py'
adding 'wormhole/test/dilate/test_full.py'
adding 'wormhole/test/dilate/test_inbound.py'
adding 'wormhole/test/dilate/test_manager.py'
adding 'wormhole/test/dilate/test_outbound.py'
adding 'wormhole/test/dilate/test_parse.py'
adding 'wormhole/test/dilate/test_record.py'
adding 'wormhole/test/dilate/test_subchannel.py'
adding 'magic_wormhole-0.17.0.dist-info/LICENSE'
adding 'magic_wormhole-0.17.0.dist-info/METADATA'
adding 'magic_wormhole-0.17.0.dist-info/WHEEL'
adding 'magic_wormhole-0.17.0.dist-info/entry_points.txt'
adding 'magic_wormhole-0.17.0.dist-info/top_level.txt'
adding 'magic_wormhole-0.17.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mmagic_wormhole-0.17.0-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for magic_wormhole-0.17.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed magic_wormhole-0.17.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/p647qv06hrflblr4xinc1vrny5x392j9-python3.12-magic-wormhole-0.17.0
checking for references to /build/ in /nix/store/p647qv06hrflblr4xinc1vrny5x392j9-python3.12-magic-wormhole-0.17.0...
gzipping man pages under /nix/store/p647qv06hrflblr4xinc1vrny5x392j9-python3.12-magic-wormhole-0.17.0/share/man/
patching script interpreter paths in /nix/store/p647qv06hrflblr4xinc1vrny5x392j9-python3.12-magic-wormhole-0.17.0
stripping (with command strip and flags -S -p) in  /nix/store/p647qv06hrflblr4xinc1vrny5x392j9-python3.12-magic-wormhole-0.17.0/lib /nix/store/p647qv06hrflblr4xinc1vrny5x392j9-python3.12-magic-wormhole-0.17.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/c9fnf2gh810xzm7vgw7x840yvxcdsxia-python3.12-magic-wormhole-0.17.0-dist
checking for references to /build/ in /nix/store/c9fnf2gh810xzm7vgw7x840yvxcdsxia-python3.12-magic-wormhole-0.17.0-dist...
patching script interpreter paths in /nix/store/c9fnf2gh810xzm7vgw7x840yvxcdsxia-python3.12-magic-wormhole-0.17.0-dist
Rewriting #!/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3.12 to #!/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8
wrapping `/nix/store/p647qv06hrflblr4xinc1vrny5x392j9-python3.12-magic-wormhole-0.17.0/bin/wormhole'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.12.8, pytest-8.3.3, pluggy-1.5.0
rootdir: /build/source
[1mcollecting ... [0m[1m
collecting 1 item                                                              [0m[1m
collecting 333 items                                                           [0m[1m
collected 456 items                                                            [0m

src/wormhole/test/dilate/test_connect.py [32m.[0m[33m                               [  0%][0m
src/wormhole/test/dilate/test_connection.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                     [  1%][0m
src/wormhole/test/dilate/test_connector.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [  8%]
[0m[33m                                                                         [  8%][0m
src/wormhole/test/dilate/test_encoding.py [32m.[0m[33m                              [  8%][0m
src/wormhole/test/dilate/test_endpoints.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                  [ 11%][0m
src/wormhole/test/dilate/test_framer.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                           [ 12%][0m
src/wormhole/test/dilate/test_full.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                               [ 13%][0m
src/wormhole/test/dilate/test_inbound.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                            [ 14%][0m
src/wormhole/test/dilate/test_manager.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                  [ 17%][0m
src/wormhole/test/dilate/test_outbound.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m          [ 21%][0m
src/wormhole/test/dilate/test_parse.py [32m.[0m[32m.[0m[33m                                [ 22%][0m
src/wormhole/test/dilate/test_record.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                           [ 23%][0m
src/wormhole/test/dilate/test_subchannel.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m              [ 26%][0m
src/wormhole/test/test_args.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m           [ 33%][0m
src/wormhole/test/test_cli.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 42%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                                      [ 47%][0m
src/wormhole/test/test_eventual.py [32m.[0m[32m.[0m[32m.[0m[33m                                   [ 47%][0m
src/wormhole/test/test_hints.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                  [ 49%][0m
src/wormhole/test/test_hkdf.py [32m.[0m[32m.[0m[33m                                        [ 49%][0m
src/wormhole/test/test_ipaddrs.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                  [ 50%][0m
src/wormhole/test/test_journal.py [32m.[0m[32m.[0m[33m                                     [ 51%][0m
src/wormhole/test/test_keys.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                     [ 52%][0m
src/wormhole/test/test_machines.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 60%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                          [ 67%][0m
src/wormhole/test/test_observer.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                               [ 68%][0m
src/wormhole/test/test_rlcompleter.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                     [ 71%][0m
src/wormhole/test/test_ssh.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                      [ 73%][0m
src/wormhole/test/test_tor_manager.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                           [ 74%][0m
src/wormhole/test/test_transit.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 83%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                             [ 89%][0m
src/wormhole/test/test_util.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                   [ 90%][0m
src/wormhole/test/test_util_attrs_zope.py [32m.[0m[32m.[0m[32m.[0m[31m                            [ 91%][0m
src/wormhole/test/test_wordlist.py [32m.[0m[32m.[0m[31m                                    [ 91%][0m
src/wormhole/test/test_wormhole.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m    [ 99%][0m
src/wormhole/test/test_xfer_util.py [32m.[0m[32m.[0m[32m.[0m[31m                                  [100%][0m

=================================== FAILURES ===================================
[31m[1m________________ InboundConnectionFactory.test_log_other_errors ________________[0m

self = <wormhole.test.test_transit.InboundConnectionFactory testMethod=test_log_other_errors>

    def test_log_other_errors(self):
        f = transit.InboundConnectionFactory("owner")
        f.protocol = MockConnection
        d = f.whenDone()
        self.assertNoResult(d)
    
        addr = address.HostnameAddress("example.com", 1234)
        p1 = f.buildProtocol(addr)
    
        # if the Connection protocol throws an unexpected error, that should
        # get logged to the Twisted logs (as an Unhandled Error in Deferred)
        # so we can diagnose the bug
        f.connectionWasMade(p1)
        our_error = RandomError("boom1")
        p1._d.errback(our_error)
        self.assertNoResult(d)
    
        log.msg("=== note: the next RandomError is expected ===")
        # Make sure the Deferred has gone out of scope, so the UnhandledError
        # happens quickly. We must manually break the gc cycle.
        del p1._d
        gc.collect()  # make PyPy happy
        errors = self.flushLoggedErrors(RandomError)
>       self.assertEqual(1, len(errors))

[1m[31msrc/wormhole/test/test_transit.py[0m:496: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/nmhc5z32ibymjaj7kqhf8ns3139q782z-python3.12-twisted-24.10.0/lib/python3.12/site-packages/twisted/trial/_synctest.py[0m:444: in assertEqual
    super().assertEqual(first, second, msg)
[1m[31mE   twisted.trial.unittest.FailTest: 1 != 0[0m
[33m=============================== warnings summary ===============================[0m
../../nix/store/zznviswxw7sk15z8n0wi539r5aqac6zq-python3.12-magic-wormhole-mailbox-server-0.5.1/lib/python3.12/site-packages/wormhole_mailbox_server/database.py:5
  /nix/store/zznviswxw7sk15z8n0wi539r5aqac6zq-python3.12-magic-wormhole-mailbox-server-0.5.1/lib/python3.12/site-packages/wormhole_mailbox_server/database.py:5: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
    from pkg_resources import resource_string

../../nix/store/sfifx7g499n2xfvs5hzvw3mxinn0i17x-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/pkg_resources/__init__.py:3154
../../nix/store/sfifx7g499n2xfvs5hzvw3mxinn0i17x-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/pkg_resources/__init__.py:3154
  /nix/store/sfifx7g499n2xfvs5hzvw3mxinn0i17x-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/pkg_resources/__init__.py:3154: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('zope')`.
  Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
    declare_namespace(pkg)

../../nix/store/nmhc5z32ibymjaj7kqhf8ns3139q782z-python3.12-twisted-24.10.0/lib/python3.12/site-packages/twisted/web/static.py:35
  /nix/store/nmhc5z32ibymjaj7kqhf8ns3139q782z-python3.12-twisted-24.10.0/lib/python3.12/site-packages/twisted/web/static.py:35: DeprecationWarning: twisted.web.resource._UnsafeNoResource.__init__ was deprecated in Twisted 22.10.0; please use Use twisted.web.pages.notFound instead, which properly escapes HTML. instead
    dangerousPathError = resource._UnsafeNoResource("Invalid request URL.")

../../nix/store/nmhc5z32ibymjaj7kqhf8ns3139q782z-python3.12-twisted-24.10.0/lib/python3.12/site-packages/twisted/web/static.py:264
  /nix/store/nmhc5z32ibymjaj7kqhf8ns3139q782z-python3.12-twisted-24.10.0/lib/python3.12/site-packages/twisted/web/static.py:264: DeprecationWarning: twisted.web.resource._UnsafeNoResource.__init__ was deprecated in Twisted 22.10.0; please use Use twisted.web.pages.notFound instead, which properly escapes HTML. instead
    childNotFound = resource._UnsafeNoResource("File not found.")

../../nix/store/nmhc5z32ibymjaj7kqhf8ns3139q782z-python3.12-twisted-24.10.0/lib/python3.12/site-packages/twisted/web/static.py:265
  /nix/store/nmhc5z32ibymjaj7kqhf8ns3139q782z-python3.12-twisted-24.10.0/lib/python3.12/site-packages/twisted/web/static.py:265: DeprecationWarning: twisted.web.resource._UnsafeForbiddenResource.__init__ was deprecated in Twisted 22.10.0; please use Use twisted.web.pages.forbidden instead, which properly escapes HTML. instead
    forbidden = resource._UnsafeForbiddenResource()

src/wormhole/test/dilate/test_endpoints.py::Control::test_early_succeed
src/wormhole/test/dilate/test_endpoints.py::Control::test_late_succeed
src/wormhole/test/dilate/test_full.py::Full::test_control
src/wormhole/test/dilate/test_full.py::Full::test_control
src/wormhole/test/dilate/test_full.py::Reconnect::test_data_while_offline
src/wormhole/test/dilate/test_full.py::Reconnect::test_data_while_offline
src/wormhole/test/dilate/test_full.py::Reconnect::test_reconnect
src/wormhole/test/dilate/test_full.py::Reconnect::test_reconnect
  /build/source/src/wormhole/_dilation/subchannel.py:350: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(p)

src/wormhole/test/dilate/test_endpoints.py::Connector::test_early_succeed
src/wormhole/test/dilate/test_endpoints.py::Connector::test_late_succeed
src/wormhole/test/dilate/test_full.py::Endpoints::test_endpoints
src/wormhole/test/dilate/test_full.py::Endpoints::test_endpoints
  /build/source/src/wormhole/_dilation/subchannel.py:384: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(p)

src/wormhole/test/dilate/test_endpoints.py::Listener::test_early_succeed
src/wormhole/test/dilate/test_endpoints.py::Listener::test_late_succeed
src/wormhole/test/dilate/test_full.py::Endpoints::test_endpoints
  /build/source/src/wormhole/_dilation/subchannel.py:430: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(lp)

src/wormhole/test/dilate/test_full.py: 4 warnings
src/wormhole/test/test_cli.py: 31 warnings
src/wormhole/test/test_transit.py: 2 warnings
src/wormhole/test/test_wormhole.py: 22 warnings
src/wormhole/test/test_xfer_util.py: 3 warnings
  /build/source/src/wormhole/test/common.py:109: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    defer.returnValue(None)

src/wormhole/test/test_cli.py::PregeneratedCode::test_directory
  /build/source/src/wormhole/test/test_cli.py:290: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(utf8_locales[wanted.lower()])

src/wormhole/test/test_cli.py::PregeneratedCode::test_directory
  /build/source/src/wormhole/test/test_cli.py:266: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(self._best_locale)

src/wormhole/test/test_cli.py: 21 warnings
  /build/source/src/wormhole/test/test_cli.py:349: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(locale_env)

src/wormhole/test/test_cli.py: 30 warnings
src/wormhole/test/test_transit.py: 18 warnings
  /build/source/src/wormhole/transit.py:630: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(hints)

src/wormhole/test/test_cli.py: 38 warnings
  /build/source/src/wormhole/cli/cmd_receive.py:204: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(them_d)

src/wormhole/test/test_cli.py: 22 warnings
src/wormhole/test/test_transit.py: 10 warnings
  /build/source/src/wormhole/transit.py:770: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(winner)

src/wormhole/test/test_cli.py: 11 warnings
  /build/source/src/wormhole/cli/cmd_receive.py:407: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(record_pipe)

src/wormhole/test/test_cli.py: 11 warnings
  /build/source/src/wormhole/cli/cmd_receive.py:434: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(datahash)

src/wormhole/test/test_cli.py: 19 warnings
  /build/source/src/wormhole/cli/cmd_receive.py:189: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(None)

src/wormhole/test/test_cli.py: 19 warnings
  /build/source/src/wormhole/cli/cmd_send.py:233: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(None)

src/wormhole/test/test_cli.py: 19 warnings
  /build/source/src/wormhole/cli/cmd_receive.py:105: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(res)

src/wormhole/test/test_cli.py: 19 warnings
  /build/source/src/wormhole/cli/cmd_send.py:80: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(res)

src/wormhole/test/test_cli.py: 20 warnings
  /build/source/src/wormhole/test/test_cli.py:263: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(self._best_locale)

src/wormhole/test/test_cli.py::PregeneratedCode::test_fail_directory_noclobber
src/wormhole/test/test_cli.py::PregeneratedCode::test_fail_directory_toobig
src/wormhole/test/test_cli.py::PregeneratedCode::test_fail_file_noclobber
src/wormhole/test/test_cli.py::PregeneratedCode::test_fail_file_toobig
src/wormhole/test/test_cli.py::NotWelcome::test_receiver
src/wormhole/test/test_cli.py::NoServer::test_receiver
src/wormhole/test/test_cli.py::Cleanup::test_text_wrong_password
src/wormhole/test/test_cli.py::Dispatch::test_debug_state_receive
  /build/source/src/wormhole/cli/cmd_receive.py:116: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(f)

src/wormhole/test/test_cli.py::PregeneratedCode::test_fail_directory_noclobber
src/wormhole/test/test_cli.py::PregeneratedCode::test_fail_directory_toobig
src/wormhole/test/test_cli.py::PregeneratedCode::test_fail_file_noclobber
src/wormhole/test/test_cli.py::PregeneratedCode::test_fail_file_toobig
src/wormhole/test/test_cli.py::NotWelcome::test_sender
src/wormhole/test/test_cli.py::NoServer::test_sender
src/wormhole/test/test_cli.py::NoServer::test_sender_allocation
src/wormhole/test/test_cli.py::Cleanup::test_text_wrong_password
src/wormhole/test/test_cli.py::Dispatch::test_debug_state_send
  /build/source/src/wormhole/cli/cmd_send.py:91: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(f)

src/wormhole/test/test_cli.py::PregeneratedCode::test_slow_sender_text
src/wormhole/test/test_cli.py::PregeneratedCode::test_slow_text
src/wormhole/test/test_cli.py::PregeneratedCode::test_text
src/wormhole/test/test_cli.py::PregeneratedCode::test_text_tor
src/wormhole/test/test_cli.py::PregeneratedCode::test_text_verify
src/wormhole/test/test_cli.py::ZeroMode::test_text
src/wormhole/test/test_cli.py::Cleanup::test_text
src/wormhole/test/test_cli.py::AppID::test_override
  /build/source/src/wormhole/cli/cmd_receive.py:277: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(None)

src/wormhole/test/test_cli.py::PregeneratedCode::test_slow_sender_text
src/wormhole/test/test_cli.py::PregeneratedCode::test_slow_text
src/wormhole/test/test_cli.py::PregeneratedCode::test_text
src/wormhole/test/test_cli.py::PregeneratedCode::test_text_tor
src/wormhole/test/test_cli.py::PregeneratedCode::test_text_verify
src/wormhole/test/test_cli.py::ZeroMode::test_text
src/wormhole/test/test_cli.py::Cleanup::test_text
src/wormhole/test/test_cli.py::AppID::test_override
  /build/source/src/wormhole/cli/cmd_send.py:396: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(None)  # terminates this function

src/wormhole/test/test_cli.py::PregeneratedCode::test_text_subprocess
src/wormhole/test/test_cli.py::PregeneratedCode::test_text_subprocess
  /nix/store/nmhc5z32ibymjaj7kqhf8ns3139q782z-python3.12-twisted-24.10.0/lib/python3.12/site-packages/twisted/internet/process.py:409: DeprecationWarning: This process (pid=473) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

src/wormhole/test/test_machines.py::Rendezvous::test_basic
src/wormhole/test/test_machines.py::Rendezvous::test_endpoints
src/wormhole/test/test_machines.py::Rendezvous::test_websocket_failure
src/wormhole/test/test_machines.py::Rendezvous::test_websocket_lost
  /build/source/src/wormhole/_rendezvous.py:110: DeprecationWarning: Passing HostnameEndpoint a reactor that does not provide IReactorPluggableNameResolver (builtins.object) was deprecated in Twisted 17.5.0; please use a reactor that provides IReactorPluggableNameResolver instead
    return endpoints.HostnameEndpoint(self._reactor, p.hostname, port)

src/wormhole/test/test_rlcompleter.py::Input::test_wrapper
  /build/source/src/wormhole/_rlcompleter.py:216: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(used_completion)

src/wormhole/test/test_tor_manager.py::Tor::test_connect
src/wormhole/test/test_tor_manager.py::Tor::test_connect_custom_control_port
src/wormhole/test/test_tor_manager.py::Tor::test_connect_fails
src/wormhole/test/test_tor_manager.py::Tor::test_launch
  /build/source/src/wormhole/tor_manager.py:116: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(tor)

src/wormhole/test/test_transit.py::Transit::test_success_direct
  /build/source/src/wormhole/_hints.py:108: DeprecationWarning: Passing HostnameEndpoint a reactor that does not provide IReactorPluggableNameResolver (unittest.mock.Mock) was deprecated in Twisted 17.5.0; please use a reactor that provides IReactorPluggableNameResolver instead
    return HostnameEndpoint(reactor, hint.hostname, hint.port)

src/wormhole/test/test_wormhole.py: 10 warnings
  /build/source/src/wormhole/test/test_wormhole.py:702: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(inner)

src/wormhole/test/test_wormhole.py::InitialFailure::test_bad_dns
src/wormhole/test/test_wormhole.py::InitialFailure::test_bad_dns
src/wormhole/test/test_wormhole.py::InitialFailure::test_bad_dns
src/wormhole/test/test_wormhole.py::InitialFailure::test_bad_dns
src/wormhole/test/test_wormhole.py::InitialFailure::test_bad_dns
  /build/source/src/wormhole/test/test_wormhole.py:678: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(inner)

src/wormhole/test/test_xfer_util.py::Xfer::test_make_code
src/wormhole/test/test_xfer_util.py::Xfer::test_on_code
src/wormhole/test/test_xfer_util.py::Xfer::test_xfer
  /build/source/src/wormhole/xfer_util.py:75: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(msg)

src/wormhole/test/test_xfer_util.py::Xfer::test_make_code
src/wormhole/test/test_xfer_util.py::Xfer::test_on_code
src/wormhole/test/test_xfer_util.py::Xfer::test_xfer
  /build/source/src/wormhole/xfer_util.py:131: DeprecationWarning: twisted.internet.defer.returnValue was deprecated in Twisted 24.7.0; please use standard return statement instead
    returnValue(None)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m src/wormhole/test/test_transit.py::[1mInboundConnectionFactory::test_log_other_errors[0m - twisted.trial.unittest.FailTest: 1 != 0
[31m================= [31m[1m1 failed[0m, [32m455 passed[0m, [33m408 warnings[0m[31m in 47.80s[0m[31m =================[0m
```
## Additional context

We are on unstable, our flake can be found at https://git.collective-conciousness.monster/Ittihadyya/adyya-flake, relevant commit is https://git.collective-conciousness.monster/Ittihadyya/adyya-flake/commit/f795228518f673a3c7a5a5bc0e3ada7141c0e6c3.

## Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`

## Notify maintainers
@mjoerg

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368842
