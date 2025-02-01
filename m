From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nakama: init at 3.26.0
Date: Sat, 01 Feb 2025 20:14:09 +0000
Message-ID: <378552.rc1938338017@nixpkgs.nixlore.dev>
In-Reply-To: <378552.patch.9fe21abcd015@nixpkgs.nixlore.dev>
References: <378552@nixpkgs.nixlore.dev> <378552.patch.9fe21abcd015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378552#discussion_r1938338017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nakama/package.nix b/pkgs/by-name/na/nakama/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildGoModule rec {
> +  pname = "nakama";
> +  version = "3.26.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "heroiclabs";
> +    repo = "nakama";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
