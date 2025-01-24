From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: 0.9.2 -> 0.9.3
Date: Fri, 24 Jan 2025 05:01:05 +0000
Message-ID: <375315.rc1928090401@nixpkgs.nixlore.dev>
In-Reply-To: <375315.rc1927758729@nixpkgs.nixlore.dev>
References: <375315@nixpkgs.nixlore.dev> <375315.rc1927758729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375315#discussion_r1928090401
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
> @@ -16,18 +16,19 @@
> [...]
> +  version = "0.9.3";
>  
>    src = fetchFromGitHub {
>      owner = "gojue";
>      repo = "ecapture";
> -    tag = "v${version}";
> -    hash = "sha256-UPWREeyB2YLYU3B4Rxr5oPoOfksL/lnllWyaFxhAe/0=";
> +    rev = "v${version}";

I may miss something when running nixpkgs-update.
