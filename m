From: "naggie" <naggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Mon, 02 Jun 2025 08:07:32 +0000
Message-ID: <408421.rc2120372540@nixpkgs.nixlore.dev>
In-Reply-To: <408421.rc2120331296@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.rc2120331296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2120372540
X-GitHub-Login: naggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsnet/package.nix b/pkgs/by-name/ds/dsnet/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = {
> +    description = "Fast command to manage a centralised Wireguard VPN";
> +    homepage = "https://github.com/naggie/dsnet";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ naggie ];
> +    mainProgram = "bin/dsnet";

I tried this originally but figured it was causing a CI issue. Will try again.
