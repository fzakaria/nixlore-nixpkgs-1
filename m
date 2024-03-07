From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gosmee: init at 0.21.0
Date: Thu, 07 Mar 2024 21:34:03 +0000
Message-ID: <284789.rc1516863262@nixpkgs.nixlore.dev>
In-Reply-To: <284789.patch.666df9d6ac5e@nixpkgs.nixlore.dev>
References: <284789@nixpkgs.nixlore.dev> <284789.patch.666df9d6ac5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284789#discussion_r1516863262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gosmee/package.nix b/pkgs/by-name/go/gosmee/package.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +}:
> +
> +buildGoModule rec {
> +  name = "gosmee-${version}";

```suggestion
  pname = "gosmee";
```
