From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mp4fpsmod: init at 0.27
Date: Mon, 19 Aug 2024 18:39:47 +0000
Message-ID: <333636.rc1722203382@nixpkgs.nixlore.dev>
In-Reply-To: <333636.patch.a2faa154b2d8@nixpkgs.nixlore.dev>
References: <333636@nixpkgs.nixlore.dev> <333636.patch.a2faa154b2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333636#discussion_r1722203382
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mp4fpsmod/package.nix b/pkgs/by-name/mp/mp4fpsmod/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "mp4fpsmod";
> +  version = "0.27-unstable-2023-12-30";
> +
> +  src = fetchFromGitHub {
> +    owner = "nu774";
> +    repo = "mp4fpsmod";
> +    rev = "e2dd065012f4d2c7e42d4acdefee2ffdc50d3d86";
> +    sha256 = "sha256-54pkjlvLLi4pLlQA/l+v4Mx5HlloR6GiB2GP71A0x/g=";

- #325892
```suggestion
    hash = "sha256-54pkjlvLLi4pLlQA/l+v4Mx5HlloR6GiB2GP71A0x/g=";
```
