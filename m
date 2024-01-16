From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: 9.10.0 -> 10.0.0
Date: Tue, 16 Jan 2024 11:43:01 +0000
Message-ID: <281303.c1893578391@nixpkgs.nixlore.dev>
In-Reply-To: <281303@nixpkgs.nixlore.dev>
References: <281303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281303#issuecomment-1893578391
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output of `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`:
```
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
error: builder for '/nix/store/bwjxdac7qyqbjwx6msc9j082llgxwx26-nixops-unstable-2023-12-17.drv' failed with exit code 1;
       last 10 log lines:
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built nixops-2.0.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for nixops-2.0.0-py3-none-any.whl
       >   - prettytable<0.8.0,>=0.7.2 not satisfied by version 3.9.0
       For full logs, run 'nix log /nix/store/bwjxdac7qyqbjwx6msc9j082llgxwx26-nixops-unstable-2023-12-17.drv'.
error: 1 dependencies of derivation '/nix/store/pq3nmvhba55gz3hyj1gvyqbkkrii762y-python3.11-nixops-digitalocean-unstable-2022-08-14.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mrzing4vsz5dgxk65b7akqnjc6nkaf02-python3.11-nixops-encrypted-links-unstable-2021-02-16.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sxj52v49m8xamjczz8az799jm8gs787m-python3.11-nixops-hercules-ci-unstable-2021-10-06.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m0q7vas726dz5jr8gcn2s0jxwkw15psw-python3.11-nixops-hetznercloud-unstable-2023-02-19.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y1ar5lc5v6k3rgbj0aq1546k2w0gy6mc-python3.11-nixops-libvirtd-unstable-2023-09-01.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9z4p9sbhhm50bgbrarwhc1zzqr522bc9-python3.11-nixops-vbox-unstable-2023-08-10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rmdvl4ba8xalzzyvwsmikwxzwqd8kin5-python3.11-nixos-modules-contrib-unstable-2021-01-20.drv' failed to build
error: 2 dependencies of derivation '/nix/store/3bdpidsclfsck62ahvbpq65v0d351xpa-python3.11-nixops-aws-unstable-2023-08-09.drv' failed to build
error: 2 dependencies of derivation '/nix/store/kfkz0als2x4q6ya8bsm7i3484wivhi93-python3.11-nixops-gce-unstable-2023-05-26.drv' failed to build
error: 2 dependencies of derivation '/nix/store/sa9ss5dzmwgcvgm05kx8k9xpcnhwnrpr-python3.11-nixops-hetzner-unstable-2022-04-23.drv' failed to build
error: 9 dependencies of derivation '/nix/store/k5b8mx91zdvix846l2qg86ax9hsccvyv-nixops-unstable-2023-12-17.drv' failed to build
[1/17/35 built (1 failed), 1193 copied (12276.5/12281.2 MiB), 3107.1 MiB DL] building multipass-1.13.0 (buildPhase): [ 87%]herror: builder for '/nix/store/b1gpsbby32zki9w0ic224qpwswd5gg0r-virt-manager-4.1.0.drv' failed with exit code 1;
       last 10 log lines:
       >     raise libvirtError('virDomainAttachDeviceFlags() failed')
       > libvirt.libvirtError: unsupported configuration: hotplug is not supported for hostdev subsys type 'default'
       >
       >
       > TESTSUITE: Didn't find grep=not supported by the connection driver: virDomainAttachDevice
       >
       > =========================== short test summary info ============================
       > FAILED tests/test_cli.py::testCLI0261virt_xml - AssertionError: Command was: ./virt-xml  test-for-virtxml --add-device --ho...
       > =========== 1 failed, 521 passed, 17 skipped, 4 deselected in 13.67s ===========
       > /nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/b1gpsbby32zki9w0ic224qpwswd5gg0r-virt-manager-4.1.0.drv'.
error: builder for '/nix/store/75wjh45q9hg7inmn2dy8lmzc7f9fidii-vagrant-2.3.7.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/51frfqmz7i30x0h1p8vdsmb40wdv2987-vagrant-2.3.7/lib/ruby/gems/3.1.0/gems/vagrant-2.3.7/.runner.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/bash"
       > /nix/store/51frfqmz7i30x0h1p8vdsmb40wdv2987-vagrant-2.3.7/lib/ruby/gems/3.1.0/gems/vagrant-2.3.7/bin/vagrant: interpreter directive changed from "#!/usr/bin/env ruby" to "/nix/store/mqvgyyxws079dwijpslhgmm5ylmx880a-ruby-3.1.4/bin/ruby"
       > stripping (with command strip and flags -S -p) in  /nix/store/51frfqmz7i30x0h1p8vdsmb40wdv2987-vagrant-2.3.7/lib /nix/store/51frfqmz7i30x0h1p8vdsmb40wdv2987-vagrant-2.3.7/bin
       > rewriting symlink /nix/store/51frfqmz7i30x0h1p8vdsmb40wdv2987-vagrant-2.3.7/nix-support/gem-meta/spec to be relative to /nix/store/51frfqmz7i30x0h1p8vdsmb40wdv2987-vagrant-2.3.7
       > Running phase: installCheckPhase
       > Vagrant failed to initialize at a very early stage:
       >
       > The executable 'cmd.exe' Vagrant is trying to run was not
       > found in the PATH variable. This is an error. Please verify
       > this software is installed and on the path.
       For full logs, run 'nix log /nix/store/75wjh45q9hg7inmn2dy8lmzc7f9fidii-vagrant-2.3.7.drv'.
error: 3 dependencies of derivation '/nix/store/9vrz2ldzf9mgwrssmnvngfsshcml21zd-review-shell.drv' failed to build
5 packages failed to build:
nixops_unstable nixops_unstable.dist vagrant virt-manager virt-manager.dist

36 packages built:
appvm collectd diffoscope diffoscope.dist diffoscope.man docker-machine-kvm docker-machine-kvm2 gnome.gnome-boxes guestfs-tools libguestfs libguestfs-with-appliance librenms libvirt libvirt-glib libvirt-glib.dev libvirt-glib.devdoc mgmt minikube multipass ocamlPackages.ocaml_libvirt perl536Packages.SysVirt perl536Packages.SysVirt.devdoc perl538Packages.SysVirt perl538Packages.SysVirt.devdoc python311Packages.guestfs python311Packages.guestfs.dist python311Packages.libvirt python311Packages.libvirt.dist python312Packages.guestfs python312Packages.guestfs.dist rubyPackages.ruby-libvirt rubyPackages_3_2.ruby-libvirt rubyPackages_3_3.ruby-libvirt virt-manager-qt virt-top virt-viewer

error: build log of '/nix/store/k5b8mx91zdvix846l2qg86ax9hsccvyv-nixops-unstable-2023-12-17.drv^*' is not available
error: build log of '/nix/store/qfgyg93db06w43lvnxmzs7g6v0rzqqrq-nixops-unstable-2023-12-17' is not available
error: build log of '/nix/store/k5b8mx91zdvix846l2qg86ax9hsccvyv-nixops-unstable-2023-12-17.drv^*' is not available
error: build log of '/nix/store/ji4kq064zsz3pcwyq540ax3pb8hvw2g3-nixops-unstable-2023-12-17-dist' is not available
$ /nix/store/p1l4j192w1abk7mmkg60qmvc18svhky4-nix-2.18.1/bin/nix-shell /home/mateidibu/.cache/nixpkgs-review/rev-72cdb495faa2c5597dadf02e3c1f68e67c584328/shell.nix --nix-path nixpkgs=/home/mateidibu/.cache/nixpkgs-review/rev-72cdb495faa2c5597dadf02e3c1f68e67c584328/nixpkgs nixpkgs-overlays=/run/user/1000/tmpqelztmoi
```
