From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiper: init at 0.2.1
Date: Mon, 20 May 2024 04:05:43 +0000
Message-ID: <312615.rc1606218930@nixpkgs.nixlore.dev>
In-Reply-To: <312615.patch.c78228cc020b@nixpkgs.nixlore.dev>
References: <312615@nixpkgs.nixlore.dev> <312615.patch.c78228cc020b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312615#discussion_r1606218930
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiper/package.nix b/pkgs/by-name/wi/wiper/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  stdenv,
> +  darwin,
> +  rustPlatform,
> +  fetchFromGitHub,

```suggestion
  fetchFromGitHub,
  fetchpatch
```
