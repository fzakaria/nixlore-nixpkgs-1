From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Mon, 06 May 2024 14:54:15 +0000
Message-ID: <301730.rc1591134754@nixpkgs.nixlore.dev>
In-Reply-To: <301730.patch.ef0d7b755bbf@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.patch.ef0d7b755bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1591134754
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "spectral-language-server";
> +  version = "1.0.8-unstable-2023-06-06";
> +
> +  src = fetchFromGitHub {
> +    owner = "luizcorreia";
> +    repo = "spectral-language-server";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "c9a7752b08e6bba937ef4f5435902afd41b6957f";
```
My apologies. If we take the latest commit, we need to leave `rev` as the commit hash.
