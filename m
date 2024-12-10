From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox breaks with kernel 6.12
Date: Tue, 10 Dec 2024 23:18:53 +0000
Message-ID: <363887.c2533198675@nixpkgs.nixlore.dev>
In-Reply-To: <363887@nixpkgs.nixlore.dev>
References: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887#issuecomment-2533198675
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant I understand, but like @acmelabrat my (same) configuration allows coexistence of `kvm_intel` and virtualbox modules before migrating to NixOS 24.11.

If this is now no longer the case, should a check be made globally to ensure that `kvm` and `virtualbox` aren't simultaneously loaded?

In other words, if a user enables `virtualisation.virtualbox.host.enable = true;` but virtualbox still fails to run correctly for them, can a safety net or a better error or warning (e.g. at config level) be shown?
