From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mailpit: init
Date: Wed, 14 Aug 2024 13:11:11 +0000
Message-ID: <329657.rc1716900857@nixpkgs.nixlore.dev>
In-Reply-To: <329657.patch.f07601ce07a1@nixpkgs.nixlore.dev>
References: <329657@nixpkgs.nixlore.dev> <329657.patch.f07601ce07a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329657#discussion_r1716900857
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailpit.nix b/nixos/modules/services/mail/mailpit.nix
> @@ -0,0 +1,106 @@
> [...]
> +            default = "0.0.0.0:8025";
> +            type = types.str;
> +            description = ''
> +              HTTP bind interface and port for UI.
> +            '';
> +          };
> +          smtp = mkOption {
> +            default = "0.0.0.0:1025";

Maybe default to `127.0.0.1:1025`. See https://github.com/NixOS/nixpkgs/pull/329657#issuecomment-2288699086
