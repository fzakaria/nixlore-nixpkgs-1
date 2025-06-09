From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpcleaner: init at 2.0.5-unstable-2025-04-25
Date: Mon, 09 Jun 2025 20:47:07 +0000
Message-ID: <406968.rc2136485764@nixpkgs.nixlore.dev>
In-Reply-To: <406968.patch.6bacd9dad549@nixpkgs.nixlore.dev>
References: <406968@nixpkgs.nixlore.dev> <406968.patch.6bacd9dad549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406968#discussion_r2136485764
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpcleaner/package.nix b/pkgs/by-name/wp/wpcleaner/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    hash = "sha256-iaAP/5Z+ghvMAn4ke7lhRqKov/3jXr0LMwbPDZ052j0=";
> +  };
> +
> +  extraJavaArgs = [
> +    "-Dawt.useSystemAAFontSettings=lcd"
> +    "-Xms1g"
> +    "-Xmx8g"
> +  ];

This can also be moved in the `let/in` clause, they do not belong to `mkDerivation`.
