From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad-vpn: build from source, inherit mullvad version
Date: Tue, 30 Jun 2026 11:19:20 +0000
Message-ID: <414831.rc3498294916@nixpkgs.nixlore.dev>
In-Reply-To: <414831.patch.52678fc9c157@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev> <414831.patch.52678fc9c157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831#discussion_r3498294916
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
> @@ -1,186 +1,104 @@
> [...]
> +    inherit (electron.meta) platforms;
>      maintainers = with lib.maintainers; [
> -      jackr
> -      airone01
> -      sigmasquadron
> +      Br1ght0ne
> +      ymarkus
> +      ataraxiasjel

please keep me as maintainer :)
