From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: also apply GOTOffsetMap to versions 15 and 16
Date: Sun, 23 Feb 2025 00:43:08 +0000
Message-ID: <384367.rc1966635994@nixpkgs.nixlore.dev>
In-Reply-To: <384367.patch.6bb73a887270@nixpkgs.nixlore.dev>
References: <384367@nixpkgs.nixlore.dev> <384367.patch.6bb73a887270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384367#discussion_r1966635994
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -177,6 +177,12 @@ let
>                    path = ../15;
>                  }
>                ];
> +              "llvm/clear-GOTOffsetMap-when-resetting-GOT-section.patch" = [
> +                {
> +                  after = "15";

Also before 17?
