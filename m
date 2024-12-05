From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneanime: init at 1.3.6
Date: Thu, 05 Dec 2024 15:37:07 +0000
Message-ID: <361485.rc1871606578@nixpkgs.nixlore.dev>
In-Reply-To: <361485.patch.d4fc8be8a57c@nixpkgs.nixlore.dev>
References: <361485@nixpkgs.nixlore.dev> <361485.patch.d4fc8be8a57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361485#discussion_r1871606578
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

Please try replacing it with our opencc. Also remind that including upstream binaries needs to set `sourceProvenance`.
