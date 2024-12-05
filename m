From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneanime: init at 1.3.6
Date: Thu, 05 Dec 2024 15:53:59 +0000
Message-ID: <361485.rc1871634503@nixpkgs.nixlore.dev>
In-Reply-To: <361485.rc1871606578@nixpkgs.nixlore.dev>
References: <361485@nixpkgs.nixlore.dev> <361485.rc1871606578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361485#discussion_r1871634503
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = {
> +      homepage = "https://github.com/Predidit/open_chinese_convert_bridge";
> +      license = with lib.licenses; [ gpl3Plus ];
> +      platforms = [ "x86_64-linux" ];

Wait, it's not, then why do you set this ...?
