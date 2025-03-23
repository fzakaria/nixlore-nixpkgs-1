From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grav: clean up PHP extensions
Date: Sun, 23 Mar 2025 18:48:54 +0000
Message-ID: <392347.rc2009197103@nixpkgs.nixlore.dev>
In-Reply-To: <392347.rc2009194102@nixpkgs.nixlore.dev>
References: <392347@nixpkgs.nixlore.dev> <392347.rc2009194102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392347#discussion_r2009197103
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grav.nix b/nixos/modules/services/web-apps/grav.nix
> @@ -111,6 +111,7 @@ in
>                exif
>                filter
>                gd
> +              intl

e.g., something like: `enabled ++ [ apcu xml yaml ]` ?
