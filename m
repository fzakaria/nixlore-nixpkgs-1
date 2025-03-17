From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 17 Mar 2025 19:02:24 +0000
Message-ID: <388463.rc1999441475@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.cdfecf59dfd6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.cdfecf59dfd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r1999441475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot_exporter/generic.nix b/pkgs/by-name/do/dovecot_exporter/generic.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  fetchpatch,
> +  nixosTests,
> +  ...
> +}:
> +{
> +  # version, vendorHash, rev & hash are the same when building for dovecot 2.3 & 2.4

```suggestion
```
