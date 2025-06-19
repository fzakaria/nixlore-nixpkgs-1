From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.48 -> 4.0.49
Date: Thu, 19 Jun 2025 00:33:13 +0000
Message-ID: <417436.c2986132531@nixpkgs.nixlore.dev>
In-Reply-To: <417436@nixpkgs.nixlore.dev>
References: <417436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417436#issuecomment-2986132531
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417436`
Commit: `9d0f3f0b9f39a6aebd2818b3c6456911f72b9b7d`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- htcondor
- ocamlPackages.ocaml-freestanding
- qubes-core-vchan-xen

  :x: 1 package failed to build:

- collectd

  :white_check_mark: 82 packages built:

- OVMFFull
- OVMFFull.fd
- appvm
- bootiso
- distrobuilder
- docker-machine-kvm2
- fdroidserver
- fdroidserver.dist
- fwanalyzer
- fwup
- gnome-boxes
- gparted
- guestfs-tools
- ipxe
- libguestfs
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd
- librenms
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- memtest86-efi
- mgmt
- minikube
- mtools
- multipass
- ocamlPackages.ocaml_libvirt
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.xen
- python312Packages.xen.boot
- python312Packages.xen.dev
- python312Packages.xen.doc
- python312Packages.xen.man
- python313Packages.libvirt
- python313Packages.libvirt.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- solo5
- solo5.debug
- syslinux
- ubports-pdk
- unetbootin
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- wimlib
- woeusb
- xen-guest-agent

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- OVMFFull
- OVMFFull.fd
- fwanalyzer
- fwup
- gnome-boxes
- gparted
- ipxe
- memtest86-efi
- mtools
- quickemu
- ubports-pdk

---

Error logs: `x86_64-linux`

collectd
<pre>              ^
bindings/java/org/collectd/java/GenericJMXConfValue.java:112: warning: [removal] Float(float) in Float has been deprecated and marked for removal
      return (new Float((Float)obj));
              ^
bindings/java/org/collectd/java/GenericJMXConfValue.java:114: warning: [removal] Double(double) in Double has been deprecated and marked for removal
      return (new Double((Double)obj));
              ^
bindings/java/org/collectd/java/GenericJMXConfValue.java:120: warning: [removal] Integer(int) in Integer has been deprecated and marked for removal
      return (new Integer(((AtomicInteger)obj).get()));
              ^
bindings/java/org/collectd/java/GenericJMXConfValue.java:122: warning: [removal] Long(long) in Long has been deprecated and marked for removal
      return (new Long(((AtomicLong)obj).get()));
              ^
bindings/java/org/collectd/java/GenericJMXConfValue.java:431: warning: [removal] Boolean(boolean) in Boolean has been deprecated and marked for removal
    return (new Boolean(v.getBoolean()));
            ^
13 warnings
echo timestamp > classnoinst.stamp
make[1]: Leaving directory '/build/collectd-5.12.0'
make: *** [Makefile:5456: all] Error 2</pre>
