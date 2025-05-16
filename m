From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.25.1 -> 0.26.0, update nixos module and test accordingly
Date: Fri, 16 May 2025 15:22:24 +0000
Message-ID: <407644.rc2093256104@nixpkgs.nixlore.dev>
In-Reply-To: <407644.patch.0dd5cdaa3b05@nixpkgs.nixlore.dev>
References: <407644@nixpkgs.nixlore.dev> <407644.patch.0dd5cdaa3b05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407644#discussion_r2093256104
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -406,14 +406,6 @@ in
>                  '';
>                  example = [ "alice@example.com" ];
>                };
> -
> -              strip_email_domain = lib.mkOption {

Use `lib.mkRemovedOptionModule`.
