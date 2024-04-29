From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix cross: appstream, wlroots, wlogout
Date: Mon, 29 Apr 2024 18:19:17 +0000
Message-ID: <305241.rc1583519658@nixpkgs.nixlore.dev>
In-Reply-To: <305241.rc1572171094@nixpkgs.nixlore.dev>
References: <305241@nixpkgs.nixlore.dev> <305241.rc1572171094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305241#discussion_r1583519658
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -127,9 +127,11 @@ rec {
>    wlroots_0_17 = generic {
>      version = "0.17.2";
>      hash = "sha256-Of9qykyVnBURc5A2pvCMm7sLbnuuG7OPWLxodQLN2Xg=";
> +    extraNativeBuildInputs = [
> +      hwdata

I agree that this doesn't look right, so I'll hold off on this until I have an idea of why this works.
