From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Mon, 02 Jun 2025 07:35:02 +0000
Message-ID: <412746.rc2120305582@nixpkgs.nixlore.dev>
In-Reply-To: <412746.rc2119395548@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.rc2119395548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2120305582
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1377,6 +1377,41 @@ let
> [...]
> +    }
> +    ```
> +
> +    # How it works
> +
> +    Values have metadata attached to them. One of these fields is a number called "priority".
> +    When evaluating the inputs assigned to an option, the value with the highest priority wins.
> +    (Again, remember the lower the number, the higher the priority!)

Fixed.
