From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dm-mono: init at 0.0
Date: Tue, 13 May 2025 13:09:20 +0000
Message-ID: <406635.rc2086790894@nixpkgs.nixlore.dev>
In-Reply-To: <406635.patch.0b3c382ad922@nixpkgs.nixlore.dev>
References: <406635@nixpkgs.nixlore.dev> <406635.patch.0b3c382ad922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406635#discussion_r2086790894
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dm-mono/package.nix b/pkgs/by-name/dm/dm-mono/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "dm-mono";
> +  version = "0.0";

```suggestion
  version = "1.0-unstable-2020-04-15";
```
The changelog mention version `1.0`, if you want to add it within `meta.changelog`, make sure to use `finalAttrs` pattern
