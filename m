From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 11.0.0 -> 11.4.0
Date: Wed, 18 Jun 2025 02:45:21 +0000
Message-ID: <417265.c2982460860@nixpkgs.nixlore.dev>
In-Reply-To: <417265@nixpkgs.nixlore.dev>
References: <417265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417265#issuecomment-2982460860
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417265`
Commit: `908ceb597d1ab2453a9313cf6e6a463f6458b4d1`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- fdroidserver
- fdroidserver.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- virt-manager
- virtnbdbackup
- virtnbdbackup.dist

  :white_check_mark: 37 packages built:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- gnome-boxes
- libguestfs
- libguestfs.guestfsd
- librenms
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- mgmt
- minikube
- multipass
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.dist
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- vagrant
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer

---

Error logs: `x86_64-linux`

python312Packages.libvirt
<pre>  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py", line 357, in run_command
    self.distribution.run_command(command)
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py", line 1104, in run_command
    super().run_command(command)
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
    cmd_obj.run()
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/command/build.py", line 135, in run
    self.run_command(cmd_name)
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py", line 357, in run_command
    self.distribution.run_command(command)
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py", line 1104, in run_command
    super().run_command(command)
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
    cmd_obj.run()
  File "<string>", line 168, in run
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12', 'generator.py', 'libvirt', '/nix/store/6gawchg8j4x03872sh9vrdjlc6gwvdm5-libvirt-11.4.0/share/libvirt/api/libvirt-api.xml', 'py']' returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.libvirt
<pre>    cmd_obj.run()
    ~~~~~~~~~~~^^
  File "/nix/store/02ryc7nglxfpzv84db8hrw2igh7v2vav-python3.13-setuptools-78.1.0/lib/python3.13/site-packages/setuptools/_distutils/command/build.py", line 135, in run
    self.run_command(cmd_name)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/02ryc7nglxfpzv84db8hrw2igh7v2vav-python3.13-setuptools-78.1.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py", line 357, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/02ryc7nglxfpzv84db8hrw2igh7v2vav-python3.13-setuptools-78.1.0/lib/python3.13/site-packages/setuptools/dist.py", line 1104, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/02ryc7nglxfpzv84db8hrw2igh7v2vav-python3.13-setuptools-78.1.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File "<string>", line 168, in run
  File "/nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/lib/python3.13/subprocess.py", line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/bin/python3.13', 'generator.py', 'libvirt', '/nix/store/6gawchg8j4x03872sh9vrdjlc6gwvdm5-libvirt-11.4.0/share/libvirt/api/libvirt-api.xml', 'py']' returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
