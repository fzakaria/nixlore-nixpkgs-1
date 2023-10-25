From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Wed, 25 Oct 2023 13:36:37 +0000
Message-ID: <263308.rc1371777059@nixpkgs.nixlore.dev>
In-Reply-To: <263308.patch.3f2deb9e98a7@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.patch.3f2deb9e98a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1371777059
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
> @@ -1,108 +1,56 @@
> [...]
> +  ps.nixops-digitalocean
> +  ps.nixops-encrypted-links
> +  ps.nixops-gce
> +  ps.nixops-hercules-ci
> +  ps.nixops-hetzner
> +  ps.nixops-hetznercloud
> +  ps.nixops-libvirtd
> +  ps.nixops-vbox

What's the reasoning behind adding these nine by default rather than all of them?
