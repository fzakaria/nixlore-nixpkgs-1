From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-source: copy node_headers.tar to new 'header' output
Date: Mon, 06 Jan 2025 02:59:40 +0000
Message-ID: <371189.rc1903594980@nixpkgs.nixlore.dev>
In-Reply-To: <371189.patch.e045b360f351@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev> <371189.patch.e045b360f351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189#discussion_r1903594980
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -272,21 +279,6 @@ in
> [...]
> -        runHook preInstall
> -        mv ${name} $out
> -        runHook postInstall
> -      '';
> -    };
>    };
>  
>    meta = with lib; {

remove with lib
