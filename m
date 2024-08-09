From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanha: init at 0.1.2
Date: Fri, 09 Aug 2024 19:41:54 +0000
Message-ID: <333493.rc1712056626@nixpkgs.nixlore.dev>
In-Reply-To: <333493.patch.4e936c8316c6@nixpkgs.nixlore.dev>
References: <333493@nixpkgs.nixlore.dev> <333493.patch.4e936c8316c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333493#discussion_r1712056626
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanha/package.nix b/pkgs/by-name/ka/kanha/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchCrate,
> +  stdenv,
> +  darwin,
> +  pkgs,

```suggestion
  openssl,
```

never pass in `pkgs`
