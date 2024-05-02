From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] invidious: 0.20.1-unstable-2024-04-10 -> 2.20240427
Date: Thu, 02 May 2024 11:28:29 +0000
Message-ID: <307083.rc1587478600@nixpkgs.nixlore.dev>
In-Reply-To: <307083.rc1587314635@nixpkgs.nixlore.dev>
References: <307083@nixpkgs.nixlore.dev> <307083.rc1587314635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307083#discussion_r1587478600
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
> @@ -110,6 +126,10 @@ crystal.buildCrystalPackage rec {
>      mainProgram = "invidious";
>      homepage = "https://invidious.io/";
>      license = licenses.agpl3Plus;
> -    maintainers = with maintainers; [ sbruder ];
> +    maintainers = with maintainers; [
> +      _999eagle
> +      GaetanLepage
> +      sbruder

Done
