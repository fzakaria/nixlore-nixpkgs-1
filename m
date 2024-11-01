From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-kvantum: init at 1.1
Date: Fri, 01 Nov 2024 06:15:17 +0000
Message-ID: <346494.rc1825464627@nixpkgs.nixlore.dev>
In-Reply-To: <346494.rc1825368546@nixpkgs.nixlore.dev>
References: <346494@nixpkgs.nixlore.dev> <346494.rc1825368546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346494#discussion_r1825464627
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-kvantum/package.nix b/pkgs/by-name/gr/gruvbox-kvantum/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    '';
> +
> +    meta = with lib; {
> +      description = "Gruvbox themes for kvantum";
> +      homepage = "https://github.com/sachnr/gruvbox-kvantum-themes";
> +      license = licenses.gpl3;
> +      platforms = platforms.linux;
> +      maintainers = [ ];

I only saw

> We encourage people who care about a package to assign themselves as a maintainer

and I'm not sure, if I want to be the one, so I didn't add myself here
