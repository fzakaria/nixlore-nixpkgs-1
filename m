From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-source: copy node_headers.tar to new 'header' output
Date: Mon, 06 Jan 2025 03:03:15 +0000
Message-ID: <371189.rc1903603346@nixpkgs.nixlore.dev>
In-Reply-To: <371189.rc1903594980@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev> <371189.rc1903594980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189#discussion_r1903603346
X-GitHub-Login: mweinelt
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

No, thanks. Copying and pasting that instruction around doesn't make it more correct.
