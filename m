From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 87.0 -> 91.0
Date: Thu, 03 Apr 2025 09:51:09 +0000
Message-ID: <395529.rc2026623735@nixpkgs.nixlore.dev>
In-Reply-To: <395529.rc2026619217@nixpkgs.nixlore.dev>
References: <395529@nixpkgs.nixlore.dev> <395529.rc2026619217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395529#discussion_r2026623735
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -53,24 +53,18 @@ let
> [...]
> -    rev = "release-${version}";
> -    hash = "sha256-UU57ZgH1sxCXspwfKXScw08aJYiv+k526U8q8N1tA+4=";
> +    tag = "release-${finalAttrs.version}";
> +    hash = "sha256-cBzW8zj2JxzhdMkvs8nWiBID/8FSMT7FkrZ78c0f0ts=";
>    };
>  
> -  patches = [
> -    (fetchpatch2 {

sorry, just a min
