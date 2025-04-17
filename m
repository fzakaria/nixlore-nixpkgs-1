From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.89 -> 0.0.91
Date: Thu, 17 Apr 2025 09:13:51 +0000
Message-ID: <396731.rc2048563605@nixpkgs.nixlore.dev>
In-Reply-To: <396731.rc2048535905@nixpkgs.nixlore.dev>
References: <396731@nixpkgs.nixlore.dev> <396731.rc2048535905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396731#discussion_r2048563605
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -26,7 +26,7 @@ let
>      x86_64-linux = {
>        stable = fetchurl {
>          url = "https://stable.dl2.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
> -        hash = "sha256-74M2SAJLS8u37m2bEo/Yblq822EbWWZfpLf5emvTusE=";
> +        hash = "sha256-vGRK1YJoaM4+tUaQd4f7ImaVnUkAdjH+RW7r+bOMx6I=";

Nope, darwin has its own version number separate from Linux, and they update independent of each other.
