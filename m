From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gauge: add plugin support
Date: Mon, 15 Apr 2024 16:04:58 +0000
Message-ID: <295283.rc1566033592@nixpkgs.nixlore.dev>
In-Reply-To: <295283.patch.2121428daf14@nixpkgs.nixlore.dev>
References: <295283@nixpkgs.nixlore.dev> <295283.patch.2121428daf14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295283#discussion_r1566033592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gauge/default.nix b/pkgs/development/tools/gauge/default.nix
> @@ -17,9 +23,8 @@ buildGoModule rec {
>  
>    meta = with lib; {
>      description = "Light weight cross-platform test automation";
> -    mainProgram = "gauge";

Why should we drop this?
