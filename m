From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sview: init at 20_08
Date: Sun, 15 Dec 2024 16:00:59 +0000
Message-ID: <344922.rc1885749704@nixpkgs.nixlore.dev>
In-Reply-To: <344922.patch.b5045fb4c79d@nixpkgs.nixlore.dev>
References: <344922@nixpkgs.nixlore.dev> <344922.patch.b5045fb4c79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344922#discussion_r1885749704
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Viewer for 3D stereoscopic videos and images";
> +    homepage = "https://www.sview.ru/en/";
> +    license = with licenses; [
> +      cc-by-40
> +      gpl3Only
> +    ];

It seems like the font that is downloaded is released under the apache 2 license:

https://github.com/aosp-mirror/platform_frameworks_base/tree/main/data/fonts
