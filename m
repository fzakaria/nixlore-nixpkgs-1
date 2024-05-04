From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragmap: init at 1.3.0
Date: Sat, 04 May 2024 16:02:59 +0000
Message-ID: <309006.rc1590010853@nixpkgs.nixlore.dev>
In-Reply-To: <309006.rc1590009776@nixpkgs.nixlore.dev>
References: <309006@nixpkgs.nixlore.dev> <309006.rc1590009776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309006#discussion_r1590010853
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  # Tests are launched by default from makefile
> +  doCheck = false;
> +
> +  meta = with lib; {

Unless I'm mistaken, there is a mainProgram defined as `dragen-os` ?
