From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traderepublic-portfolio-downloader: init at 0.18.0
Date: Sat, 08 Feb 2025 15:04:06 +0000
Message-ID: <379381.rc1947840691@nixpkgs.nixlore.dev>
In-Reply-To: <379381.patch.ca739b571632@nixpkgs.nixlore.dev>
References: <379381@nixpkgs.nixlore.dev> <379381.patch.ca739b571632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379381#discussion_r1947840691
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix b/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "traderepublic-portfolio-downloader";
> +  version = "0.16.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dhojayev";
> +    repo = "traderepublic-portfolio-downloader";
> +    tag = "v${version}";
> +    sha256 = "sha256-EXMG+53KKCTbuTLiybO9Zwsog8oOkd1Jrp8+eIFDYoE=";

this should be `hash = "sha256-..."`
