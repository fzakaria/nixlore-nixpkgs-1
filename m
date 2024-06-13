From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numad: 0.5 -> 0.5-unstable-2023-09-06
Date: Thu, 13 Jun 2024 00:50:34 +0000
Message-ID: <315168.r2114457142@nixpkgs.nixlore.dev>
In-Reply-To: <315168@nixpkgs.nixlore.dev>
References: <315168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315168#pullrequestreview-2114457142
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 315168` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- libvmi
- nixops_unstablePlugins.nixops-libvirtd
- nixops_unstablePlugins.nixops-libvirtd.dist
- nixops_unstablePlugins.nixops-virtd
- nixops_unstablePlugins.nixops-virtd.dist
- nixops_unstable_full
- nixops_unstable_full.dist

  40 packages built:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- gnome.gnome-boxes
- guestfs-tools
- htcondor
- libguestfs
- librenms
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- mgmt
- minikube
- multipass
- numad
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- rubyPackages.ruby-libvirt (rubyPackages_3_1.ruby-libvirt)
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_3.ruby-libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-manager.dist
- virt-top
- virt-viewer

---

This catapults us forward 12 years.

They did indeed switch to 1.0.0 [11 years ago](https://pagure.io/numad/c/a1f2291dd92e5843dd93956312f280934ed24ad9), which no-one else seems to have picked up on https://repology.org/project/numad/versions

There is also the VERSION_STRING [here](https://pagure.io/numad/blob/master/f/numad.c#_60) stuck at `20150602` which debian reports.

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
