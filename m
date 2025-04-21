From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immersed: add option to open firewall ports and libraries for hardware encoding support
Date: Mon, 21 Apr 2025 14:21:28 +0000
Message-ID: <399766.rc2052455507@nixpkgs.nixlore.dev>
In-Reply-To: <399766.rc2051057937@nixpkgs.nixlore.dev>
References: <399766@nixpkgs.nixlore.dev> <399766.rc2051057937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399766#discussion_r2052455507
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
> @@ -25,6 +25,8 @@ appimageTools.wrapAppImage {
>  
>    extraPkgs =
>      pkgs: with pkgs; [
> +      libva
> +      intel-media-driver

I haven't included the other backends as I miss the hardware to test whether their setup actually works, but we can indeed add them and wait for feedback by someone who can give them a try.
