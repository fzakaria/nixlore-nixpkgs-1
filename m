From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqtdbustest: unstable-2017-01-06 -> 0.3.2; libqtdbusmock: unstable-2017-03-16 -> 0.9.1
Date: Thu, 22 Feb 2024 16:42:50 +0000
Message-ID: <290647.rc1499552568@nixpkgs.nixlore.dev>
In-Reply-To: <290647.patch.33aae84dddb5@nixpkgs.nixlore.dev>
References: <290647@nixpkgs.nixlore.dev> <290647.patch.33aae84dddb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290647#discussion_r1499552568
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqtdbustest/default.nix b/pkgs/development/libraries/libqtdbustest/default.nix
> @@ -16,12 +16,13 @@
> [...]
> -  src = fetchbzr {
> -    url = "lp:libqtdbustest";
> -    rev = "42";
> -    sha256 = "sha256-5MQdGGtEVE/pM9u0B0xFXyITiRln9p+8/MLtrrCZqi8=";
> +  src = fetchFromGitLab {
> +    owner = "ubports";
> +    repo = "development/core/libqtdbustest";
> +    rev = "0.3.2";

```suggestion
    rev = finalAttrs.version;
```
