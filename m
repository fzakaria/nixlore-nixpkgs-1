From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gosmee: init at 0.21.0
Date: Thu, 22 Feb 2024 19:08:58 +0000
Message-ID: <284789.rc1499771285@nixpkgs.nixlore.dev>
In-Reply-To: <284789.patch.666df9d6ac5e@nixpkgs.nixlore.dev>
References: <284789@nixpkgs.nixlore.dev> <284789.patch.666df9d6ac5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284789#discussion_r1499771285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gosmee/package.nix b/pkgs/by-name/go/gosmee/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +, fetchFromGitHub
> +, installShellFiles
> +}:
> +
> +buildGoModule rec {
> +  name = "gosmee-${version}";
> +  version = "0.21.0";
> +  rev = "v${version}";

```suggestion
  pname = "gosmee";
  version = "0.21.0";
```
