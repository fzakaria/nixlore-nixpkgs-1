From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdqsort: init at unstable-2021-03-14
Date: Wed, 18 Jun 2025 10:57:44 +0000
Message-ID: <417794.rc2154306146@nixpkgs.nixlore.dev>
In-Reply-To: <417794.patch.c4f7b48d2c55@nixpkgs.nixlore.dev>
References: <417794@nixpkgs.nixlore.dev> <417794.patch.c4f7b48d2c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417794#discussion_r2154306146
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdqsort/package.nix b/pkgs/by-name/pd/pdqsort/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  stdenvNoCC,
> +  stdenv, # for tests
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation (fa: {
> +  pname = "pdqsort";
> +  version = "unstable-2021-03-14";

```suggestion
  version = "0-unstable-2021-03-14";
```
