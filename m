From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Tue, 30 Apr 2024 22:08:52 +0000
Message-ID: <307123.rc1585596692@nixpkgs.nixlore.dev>
In-Reply-To: <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1585596692
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -31,6 +31,20 @@ in {
>          example = "/shiori";
>          description = "The root of the Shiori web application";
>        };
> +
> +      httpSecretKey = mkOption {
> +        type = types.str;
> +        default = "When empty all sessions will be invalidated on server restart";

This seems like it should be the `description` and not the `default`?
