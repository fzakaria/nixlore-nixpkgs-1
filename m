From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.38 -> 4.41
Date: Sun, 27 Oct 2024 16:55:59 +0000
Message-ID: <343981.rc1818140896@nixpkgs.nixlore.dev>
In-Reply-To: <343981.rc1818125986@nixpkgs.nixlore.dev>
References: <343981@nixpkgs.nixlore.dev> <343981.rc1818125986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343981#discussion_r1818140896
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softether/package.nix b/pkgs/by-name/so/softether/package.nix
> @@ -40,11 +41,11 @@ stdenv.mkDerivation rec {
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = "Open-Source Free Cross-platform Multi-protocol VPN Program";
>      homepage = "https://www.softether.org/";
> -    license = licenses.asl20;
> -    maintainers = [ maintainers.rick68 ];
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.rick68 ];

thanks! done
