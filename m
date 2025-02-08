From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traderepublic-portfolio-downloader: init at 0.18.0
Date: Sat, 08 Feb 2025 15:03:49 +0000
Message-ID: <379381.rc1947840669@nixpkgs.nixlore.dev>
In-Reply-To: <379381.rc1947835615@nixpkgs.nixlore.dev>
References: <379381@nixpkgs.nixlore.dev> <379381.rc1947835615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379381#discussion_r1947840669
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix b/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    description = "Downloads trade republic portfolio data";
> +    homepage = "https://github.com/dhojayev/traderepublic-portfolio-downloader";
> +    changelog = "https://github.com/dhojayev/traderepublic-portfolio-downloader/releases/tag/v${version}";
> +    license = licenses.gpl3;
> +    mainProgram = "traderepublic-portfolio-downloader";
> +    maintainers = with maintainers; [ seineeloquenz ];
> +    platforms = platforms.linux;
> +  };

Agreed.
