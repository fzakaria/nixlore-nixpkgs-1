From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: Fix `meta.mainProgram`
Date: Wed, 06 Nov 2024 21:27:06 +0000
Message-ID: <354087.rc1831731571@nixpkgs.nixlore.dev>
In-Reply-To: <354087.patch.ddffc3e130fc@nixpkgs.nixlore.dev>
References: <354087@nixpkgs.nixlore.dev> <354087.patch.ddffc3e130fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354087#discussion_r1831731571
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -38,7 +38,7 @@ let
>  
>      meta = with lib; {
>        description = "Low-latency, high quality voice chat software";
> -      mainProgram = "mumble-server";
> +      mainProgram = "mumble";

Why not set it for both client and server (separately)?
