From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] dragmap: init at 1.3.0
Date: Wed, 01 May 2024 20:49:07 +0000
Message-ID: <307720.rc1586809926@nixpkgs.nixlore.dev>
In-Reply-To: <307720.patch.c5998616d5b5@nixpkgs.nixlore.dev>
References: <307720@nixpkgs.nixlore.dev> <307720.patch.c5998616d5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307720#discussion_r1586809926
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  # Tests are launched by default from makefile
> +  doCheck = false;
> +
> +  meta = with lib; {

Missing `meta.mainProgram`.
