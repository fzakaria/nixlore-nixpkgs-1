From: "adrlau" <adrlau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zpix-pixel-font: init at 3.1.8
Date: Tue, 31 Oct 2023 00:28:38 +0000
Message-ID: <264255.rc1376928006@nixpkgs.nixlore.dev>
In-Reply-To: <264255.rc1376803334@nixpkgs.nixlore.dev>
References: <264255@nixpkgs.nixlore.dev> <264255.rc1376803334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264255#discussion_r1376928006
X-GitHub-Login: adrlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zp/zpix-pixel-font/package.nix b/pkgs/by-name/zp/zpix-pixel-font/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A pixel font supporting multiple languages like English, Chinese and Japanese";
> +    homepage = "https://github.com/SolidZORO/zpix-pixel-font/";
> +    changelog = "https://github.com/SolidZORO/zpix-pixel-font/blob/master/CHANGELOG.md";
> +    license = licenses.unfreeRedistributable;

The repo defines it free for non commercial usage, but i guess that does not explicitly defines it as fine for redistribution. 
It is also a really small precompiled font, so it probably does not really matter if it does not end up in the cache.
