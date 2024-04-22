From: "HopHouse" <HopHouse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coder: add environment.extra and environment.file
Date: Mon, 22 Apr 2024 15:54:13 +0000
Message-ID: <264808.rc1574998646@nixpkgs.nixlore.dev>
In-Reply-To: <264808.rc1573347804@nixpkgs.nixlore.dev>
References: <264808@nixpkgs.nixlore.dev> <264808.rc1573347804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264808#discussion_r1574998646
X-GitHub-Login: HopHouse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -159,7 +176,7 @@ in {
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
>  
> -      environment = {
> +      environment = config.environment.extra // {

Could not find to do it myself, but @kylecarbs did it : #305993.
