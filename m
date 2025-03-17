From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: add completions
Date: Mon, 17 Mar 2025 16:18:27 +0000
Message-ID: <374349.rc1999135452@nixpkgs.nixlore.dev>
In-Reply-To: <374349.patch.6b04132c51af@nixpkgs.nixlore.dev>
References: <374349@nixpkgs.nixlore.dev> <374349.patch.6b04132c51af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374349#discussion_r1999135452
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tilt/binary.nix b/pkgs/by-name/ti/tilt/binary.nix
> @@ -4,9 +4,11 @@
> [...]
>    version,
>    tilt-assets,
> +  stdenv,
> +  installShellFiles,
>  }:
>  
> -buildGoModule rec {
> +(buildGoModule rec {

```suggestion
buildGoModule rec {
```
