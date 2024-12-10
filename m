From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/mediawiki:_allow_adding_programs_for_exte?= =?utf-8?q?nded_functionality_via=E2=80=A6?=
Date: Tue, 10 Dec 2024 18:05:53 +0000
Message-ID: <362643.rc1878579976@nixpkgs.nixlore.dev>
In-Reply-To: <362643.rc1877430335@nixpkgs.nixlore.dev>
References: <362643@nixpkgs.nixlore.dev> <362643.rc1877430335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362643#discussion_r1878579976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -276,6 +279,13 @@ in
>          description = "Contact address for password reset.";
>        };
>  
> +      path = mkOption {
> +        type = types.listOf types.package;
> +        defaultText = lib.literalExpression "with pkgs; [ diffutils imagemagick ]";

Am I missing something? I cannot see this in the config changes of this pull request.
