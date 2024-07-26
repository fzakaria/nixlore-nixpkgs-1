From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsc: init at 1.3
Date: Fri, 26 Jul 2024 19:39:14 +0000
Message-ID: <283431.rc1693509162@nixpkgs.nixlore.dev>
In-Reply-To: <283431.patch.a64183fc085d@nixpkgs.nixlore.dev>
References: <283431@nixpkgs.nixlore.dev> <283431.patch.a64183fc085d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283431#discussion_r1693509162
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsc/package.nix b/pkgs/by-name/gs/gsc/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gsc";
> +  version = "1.3";
> +
> +  src = fetchgit {
> +    url = "https://git.launchpad.net/gsc";
> +    sha256 = "sha256-U5lP8tpk8Vfsg2GMC80Az/oHdmqHApYZFX01clT/moo=";

```suggestion
    url = "https://git.launchpad.net/gsc";
    rev = "dc6a7bee9ef8bd0732e06e350239ee5fce6c49e9";
    sha256 = "sha256-cub3XtdUWokNZmri5v7EkhwGrWfP0wxbRnJ337ldQnY=";
```
