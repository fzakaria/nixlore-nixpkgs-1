From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liba2i: init at 0.6
Date: Sat, 20 Jan 2024 14:44:57 +0000
Message-ID: <282329.rc1460477512@nixpkgs.nixlore.dev>
In-Reply-To: <282329.patch.da5ded987375@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev> <282329.patch.da5ded987375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329#discussion_r1460477512
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liba2i/package.nix b/pkgs/by-name/li/liba2i/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +, fetchgit
> +, lib
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "liba2i";
> +  version = "unstable-at-2024-01-13";

```suggestion
  version = "0-unstable-2024-01-13";
```

According to most recent documentation updates (missing link - insert here later)
