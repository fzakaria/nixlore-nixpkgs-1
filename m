From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gauge: add plugin support
Date: Tue, 16 Apr 2024 06:51:06 +0000
Message-ID: <295283.rc1566810149@nixpkgs.nixlore.dev>
In-Reply-To: <295283.rc1566033592@nixpkgs.nixlore.dev>
References: <295283@nixpkgs.nixlore.dev> <295283.rc1566033592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295283#discussion_r1566810149
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gauge/default.nix b/pkgs/development/tools/gauge/default.nix
> @@ -17,9 +23,8 @@ buildGoModule rec {
>  
>    meta = with lib; {
>      description = "Light weight cross-platform test automation";
> -    mainProgram = "gauge";

we shouldn't, i messed something up while rebasing
