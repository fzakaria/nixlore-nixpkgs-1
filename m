From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 18:19:36 +0000
Message-ID: <406847.rc2331006582@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330865278@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330865278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2331006582
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,362 @@
> [...]
> +                description = ''
> +                  Set this to the URL where your accounts page is running.
> +                  This is primarily for passkey support.
> +                '';
> +              };
> +            };
> +
> +            db = {

I didn't expose it here since `settings` is already a freeform option with json secrets replacement, so users can set it via `password._secret`. The markdown file also contains an example on how to set these secrets, I hope that is enough
