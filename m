From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-kvantum: init at 1.1
Date: Fri, 01 Nov 2024 06:06:04 +0000
Message-ID: <346494.rc1825459302@nixpkgs.nixlore.dev>
In-Reply-To: <346494.rc1825368546@nixpkgs.nixlore.dev>
References: <346494@nixpkgs.nixlore.dev> <346494.rc1825368546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346494#discussion_r1825459302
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

I haven't seen this requirement
