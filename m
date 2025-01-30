From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cwtch-ui: 1.15.1 -> 1.15.4
Date: Thu, 30 Jan 2025 02:57:49 +0000
Message-ID: <377704.rc1934943861@nixpkgs.nixlore.dev>
In-Reply-To: <377704.patch.1c6c1bd101c8@nixpkgs.nixlore.dev>
References: <377704@nixpkgs.nixlore.dev> <377704.patch.1c6c1bd101c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377704#discussion_r1934943861
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
> @@ -12,18 +12,18 @@ let
> [...]
>  flutter.buildFlutterApplication rec {
>    pname = "cwtch-ui";
> -  version = "1.15.1";
> +  version = "1.15.4";
>    # This Gitea instance has archive downloads disabled, so: fetchgit
>    src = fetchgit {
>      url = "https://git.openprivacy.ca/cwtch.im/cwtch-ui";
>      rev = "v${version}";

change to tag while we're at it?
