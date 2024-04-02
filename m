From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 02 Apr 2024 09:53:08 +0000
Message-ID: <287236.rc1547527916@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1544694305@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1544694305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1547527916
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -58,6 +59,14 @@ buildGoModule rec {
>      WebKit
>    ];
>  
> +  patches = [

yeah, I just never got to the point where the PR is about to be merged and juggling 1 commit is a lot easier than 2
