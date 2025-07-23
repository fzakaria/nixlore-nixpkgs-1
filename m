From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4est: 0-unstable-2021-06-22 -> 2.8.7
Date: Wed, 23 Jul 2025 23:35:52 +0000
Message-ID: <415439.rc2226953908@nixpkgs.nixlore.dev>
In-Reply-To: <415439.patch.ec52fb35db93@nixpkgs.nixlore.dev>
References: <415439@nixpkgs.nixlore.dev> <415439.patch.ec52fb35db93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415439#discussion_r2226953908
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/p4/p4est-sc/package.nix b/pkgs/by-name/p4/p4est-sc/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  pname = "p4est-sc";
> +  version = "2.8.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "cburstedde";
> +    repo = "libsc";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-oeEYNaYx1IdEWefctgUZVUa6wnb8K3z5Il2Y9MtQwBc=";

`hash =`
