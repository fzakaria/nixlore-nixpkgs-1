From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiddify-app: refactor and fix HiddifyCli
Date: Tue, 08 Jul 2025 02:53:14 +0000
Message-ID: <422577.rc2191371838@nixpkgs.nixlore.dev>
In-Reply-To: <422577.patch.dd3ce0ee4529@nixpkgs.nixlore.dev>
References: <422577@nixpkgs.nixlore.dev> <422577.patch.dd3ce0ee4529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422577#discussion_r2191371838
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
> @@ -1,43 +1,43 @@
> [...]
>    metaCommon = {
> -    description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc";
> +    description = "Proxy client based on Sing-box universal proxy tool-chain";
>      license = with lib.licenses; [
>        unfree # upstream adds non-free additional conditions. https://github.com/hiddify/hiddify-app/blob/0f6b15057f626016fcd7a0c075f1c8c2f606110a/LICENSE.md#additional-conditions-to-gpl-v3
>        gpl3Only
>      ];
>      maintainers = with lib.maintainers; [ ];

No maintainers?
