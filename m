From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] music-player: fix build
Date: Fri, 06 Sep 2024 13:27:23 +0000
Message-ID: <339972.rc1747127903@nixpkgs.nixlore.dev>
In-Reply-To: <339972.patch.6350c71d9bea@nixpkgs.nixlore.dev>
References: <339972@nixpkgs.nixlore.dev> <339972.patch.6350c71d9bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339972#discussion_r1747127903
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-player/package.nix b/pkgs/by-name/mu/music-player/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pkg-config,
> +  protobuf,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "music-player";
> +  version = "0.2.0-alpha.14";

```suggestion
  version = "0.2.0-alpha.14-unstable-yyyy-mm-dd";
```
