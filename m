From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Tue, 09 Sep 2025 20:28:06 +0000
Message-ID: <406847.rc2334696260@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330865278@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330865278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2334696260
X-GitHub-Login: h7x4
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

Well, as long as it's mentioned somewhere, it's probably fine. I would still suggest declaring it if it's not too much trouble with the option type though, just to make it more visible in the manual or option search. But feel free to mark as resolved.
