From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traderepublic-portfolio-downloader: init at 0.18.0
Date: Wed, 05 Feb 2025 03:03:58 +0000
Message-ID: <379381.rc1942184246@nixpkgs.nixlore.dev>
In-Reply-To: <379381.patch.ca739b571632@nixpkgs.nixlore.dev>
References: <379381@nixpkgs.nixlore.dev> <379381.patch.ca739b571632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379381#discussion_r1942184246
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix b/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mv $out/bin/public $out/bin/traderepublic-portfolio-downloader
> +    rm $out/bin/dev
> +    rm $out/bin/example-generator
> +  '';
> +
> +  meta = with lib; {
> +    description = "Downloads trade republic portfolio data";
> +    homepage = "https://github.com/dhojayev/traderepublic-portfolio-downloader";

add changelog
