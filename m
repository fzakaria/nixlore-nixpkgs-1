From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 29 Mar 2024 16:57:25 +0000
Message-ID: <287236.rc1544694305@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.36c513967eed@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.36c513967eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1544694305
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -58,6 +59,14 @@ buildGoModule rec {
>      WebKit
>    ];
>  
> +  patches = [

Oh, right. This change should probably go into a separate commit
