From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix build on darwin
Date: Sun, 11 Feb 2024 02:47:12 +0000
Message-ID: <287843.c1937402252@nixpkgs.nixlore.dev>
In-Reply-To: <287843@nixpkgs.nixlore.dev>
References: <287843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287843#issuecomment-1937402252
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 287843` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- collectd
- librenms
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- virt-manager-qt

  2 packages failed to build:

- nixops_unstable
- nixops_unstable.dist

  14 packages built:

- appvm
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- mgmt
- python311Packages.libvirt
- python311Packages.libvirt.dist
- rubyPackages.ruby-libvirt (rubyPackages_3_1.ruby-libvirt)
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_3.ruby-libvirt
- virt-manager
- virt-manager.dist
- virt-viewer
