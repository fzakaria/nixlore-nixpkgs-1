From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: 0.6.0 -> 0.6.0-unstable-2024-04-26
Date: Fri, 03 May 2024 06:52:00 +0000
Message-ID: <308718.rc1588805879@nixpkgs.nixlore.dev>
In-Reply-To: <308718.rc1588790747@nixpkgs.nixlore.dev>
References: <308718@nixpkgs.nixlore.dev> <308718.rc1588790747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308718#discussion_r1588805879
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ew/eww/package.nix b/pkgs/by-name/ew/eww/package.nix
> @@ -17,13 +19,25 @@ rustPlatform.buildRustPackage rec {
> [...]
>      repo = "eww";
> -    rev = "refs/tags/v${version}";
> +    rev = "v${version}";
>      hash = "sha256-rzDnplFJNiHe+XbxbhZMEhPJMiJsmdVqtZxlxhzzpTk=";
>    };
>  
> +  patches = [
> +    # FIXME: remove with the next update

Done.
