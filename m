From: "YvesStraten" <YvesStraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: 8.2-unstable-2024-04-30 -> 8.2-unstable-2024-06-13
Date: Fri, 07 Jun 2024 04:09:15 +0000
Message-ID: <316783.rc1630622817@nixpkgs.nixlore.dev>
In-Reply-To: <316783.rc1630613456@nixpkgs.nixlore.dev>
References: <316783@nixpkgs.nixlore.dev> <316783.rc1630613456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316783#discussion_r1630622817
X-GitHub-Login: YvesStraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -29,4 +30,11 @@ picom.overrideAttrs (previousAttrs: {
>      homepage = "https://github.com/pijulius/picom";
>      maintainers = with lib.maintainers; [ YvesStraten ];
>    };
> +
> +  passthru.updateScript = nix-update-script {

I'll try to use that instead, I couldn't check whether it worked last time as I was on darwin
