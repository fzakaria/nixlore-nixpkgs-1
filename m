From: "b-eyselein" <b-eyselein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Fri, 02 Feb 2024 12:18:54 +0000
Message-ID: <284996.rc1475989969@nixpkgs.nixlore.dev>
In-Reply-To: <284996.rc1475861026@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev> <284996.rc1475861026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#discussion_r1475989969
X-GitHub-Login: b-eyselein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ondsel/package.nix b/pkgs/by-name/on/ondsel/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    '';
> +
> +
> +  meta = with lib; {
> +    description = "An engineering suite with an open-source heart (Solo version)";
> +    homepage = "https://www.ondsel.com";
> +    license = licenses.lgpl2Plus;
> +    platforms = [ "x86_64-linux" ];

Nevermind, I found another package that packages for different platforms. I've prepared the package for other platforms, but marked all others (ARM Linux, ARM + x86_64 Darwin) as broken.
