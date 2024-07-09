From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.30.5 -> 1.31.0
Date: Tue, 09 Jul 2024 16:25:25 +0000
Message-ID: <325711.rc1670839027@nixpkgs.nixlore.dev>
In-Reply-To: <325711.patch.4d8ce0754f49@nixpkgs.nixlore.dev>
References: <325711@nixpkgs.nixlore.dev> <325711.patch.4d8ce0754f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325711#discussion_r1670839027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vaultwarden/default.nix b/pkgs/tools/security/vaultwarden/default.nix
> @@ -42,7 +42,7 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/dani-garcia/vaultwarden";
>      changelog = "https://github.com/dani-garcia/vaultwarden/releases/tag/${version}";
>      license = licenses.agpl3Only;
> -    maintainers = with maintainers; [ dotlambda SuperSandro2000 ];
> +    maintainers = with maintainers; [ dotlambda SuperSandro2000 abbe ];

Two are fine, we don't need another one.
