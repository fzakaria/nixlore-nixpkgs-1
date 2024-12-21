From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wootility: 4.6.21 -> 4.7.2; wooting-udev-rules: update to latest recommended rules
Date: Sat, 21 Dec 2024 21:52:40 +0000
Message-ID: <357836.rc1894693186@nixpkgs.nixlore.dev>
In-Reply-To: <357836.rc1894671629@nixpkgs.nixlore.dev>
References: <357836@nixpkgs.nixlore.dev> <357836.rc1894671629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357836#discussion_r1894693186
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wooting-udev-rules/package.nix b/pkgs/by-name/wo/wooting-udev-rules/package.nix
> @@ -2,9 +2,9 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "wooting-udev-rules";
> -  version = "unstable-2023-03-31";
> +  version = "unstable-2024-11-20";

it should be fine here, as there is no dedicated package containing these udev rules specifically and not looking like there ever will be one. And its previously been like this too. So not a blocker in my opinion, but worth mentioning.
