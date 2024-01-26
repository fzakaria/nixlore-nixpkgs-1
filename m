From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maltego: apply review comments from maltego init PR
Date: Fri, 26 Jan 2024 18:33:10 +0000
Message-ID: <278604.rc1468004065@nixpkgs.nixlore.dev>
In-Reply-To: <278604.rc1461241940@nixpkgs.nixlore.dev>
References: <278604@nixpkgs.nixlore.dev> <278604.rc1461241940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278604#discussion_r1468004065
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -20,16 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  desktopItems = [
>      (makeDesktopItem {
> -      name = finalAttrs.pname;
> +      name = "maltego";
>        desktopName = "Maltego";
> -      exec = finalAttrs.meta.mainProgram;
> -      icon = finalAttrs.pname;
> +      exec = "maltego";

> On another note, it would be nice if we could pinpoint this stuff in the contributing docs, but I don't think that's a topic for this particular thread.

Probably, feel free to do a pr/discourse post. I'm currently too swamped for stuff like that because of $life
