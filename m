From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Tue, 26 Dec 2023 10:13:57 +0000
Message-ID: <275214.rc1436380468@nixpkgs.nixlore.dev>
In-Reply-To: <275214.rc1436171343@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev> <275214.rc1436171343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#discussion_r1436380468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -26,7 +26,8 @@ rec {
>      inherit src;
>  
>      meta = with lib; {

no idea.
