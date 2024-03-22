From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.6.1 -> 1.7.3
Date: Fri, 22 Mar 2024 13:44:55 +0000
Message-ID: <297984.rc1535609985@nixpkgs.nixlore.dev>
In-Reply-To: <297984.patch.af4164cb914d@nixpkgs.nixlore.dev>
References: <297984@nixpkgs.nixlore.dev> <297984.patch.af4164cb914d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297984#discussion_r1535609985
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -86,64 +90,70 @@
> [...]
> +  ffmpeg-hb = ffmpeg-full.overrideAttrs (old: {
>      version = ffmpeg-version;
>      src = fetchurl {
>        url = "https://www.ffmpeg.org/releases/ffmpeg-${ffmpeg-version}.tar.bz2";
> -      hash = "sha256-OaC8yNmFSfFsVwYkZ4JGpqxzbAZs69tAn5UC6RWyLys=";
> +      hash = "sha256-632j3n3TzkiplGq0R6c0a9EaOoXm77jyws5jfn9UdhE=";
>      };
>      patches = old.patches or [ ] ++ [

Maybe also add parentheses here, to make it easier to read.
```suggestion
    patches = (old.patches or [ ]) ++ [
```
