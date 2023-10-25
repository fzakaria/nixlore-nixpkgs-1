From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Wed, 25 Oct 2023 14:01:34 +0000
Message-ID: <263308.rc1371819224@nixpkgs.nixlore.dev>
In-Reply-To: <263308.rc1371777059@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.rc1371777059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1371819224
X-GitHub-Login: K900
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

That's what the previous version of the expression did.
