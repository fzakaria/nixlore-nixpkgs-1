From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brutespray: 1.8.1 -> 2.3.1
Date: Fri, 09 May 2025 06:42:20 +0000
Message-ID: <399090.rc2081035378@nixpkgs.nixlore.dev>
In-Reply-To: <399090.patch.ae1b56080d8a@nixpkgs.nixlore.dev>
References: <399090@nixpkgs.nixlore.dev> <399090.patch.ae1b56080d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399090#discussion_r2081035378
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brutespray/package.nix b/pkgs/by-name/br/brutespray/package.nix
> @@ -1,55 +1,42 @@
> [...]
>  
> -  dontBuild = true;
> -  nativeBuildInputs = [
> -    python3.pkgs.wrapPython
> -    makeWrapper
> -  ];
> -  buildInputs = [ python3 ];
> +  nativeBuildInputs = [ makeWrapper ];

makeBinaryWrapper
