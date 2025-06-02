From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Mon, 02 Jun 2025 07:35:07 +0000
Message-ID: <412746.rc2120305767@nixpkgs.nixlore.dev>
In-Reply-To: <412746.rc2119397308@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.rc2119397308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2120305767
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1377,6 +1377,41 @@ let
> [...]
> +
> +    - `priority` (number): How to prioritise the value (high number -> lower priority, low number -> higher priority )
> +    - `value` (any): The value to prioritise.
> +
> +    # Example
> +
> +    In one file the Nextcloud service could be enabled by default, but depending on some condition
> +    that could be overridden.

Fixed.
