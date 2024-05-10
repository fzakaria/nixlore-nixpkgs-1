From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins.fifc: add required runtime dependencies, 0.1.1 -> 0.1.1-unstable-2024-04-07
Date: Fri, 10 May 2024 13:23:09 +0000
Message-ID: <310552.rc1596747984@nixpkgs.nixlore.dev>
In-Reply-To: <310552.patch.f5d5d36be9e8@nixpkgs.nixlore.dev>
References: <310552@nixpkgs.nixlore.dev> <310552.patch.f5d5d36be9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310552#discussion_r1596747984
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
> @@ -1,23 +1,37 @@
> [...]
> +  pkgs,
>    buildFishPlugin,
>    fetchFromGitHub,
>  }:
>  buildFishPlugin rec {
>    pname = "fifc";
> -  version = "0.1.1";
> +  version = "unstable-2024-04-07";

This doesn't follow the [convention for unstable versions](https://github.com/NixOS/nixpkgs/blob/d42c1c8d447a388e1f2776d22c77f5642d703da6/pkgs/README.md#package-naming).
