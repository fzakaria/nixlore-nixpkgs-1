From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Fri, 02 Feb 2024 11:29:30 +0000
Message-ID: <284996.rc1475934092@nixpkgs.nixlore.dev>
In-Reply-To: <284996.rc1475855795@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev> <284996.rc1475855795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#discussion_r1475934092
X-GitHub-Login: h7x4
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

Instead of making a new pull request, could you add yourself in a commit above the existing one? (see #285686)
