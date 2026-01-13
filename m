From: "ChocolateLoverRaj" <ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rollo-x1038: init at 1.8.4
Date: Tue, 13 Jan 2026 21:20:42 +0000
Message-ID: <424852.rc2688161125@nixpkgs.nixlore.dev>
In-Reply-To: <424852.rc2687933501@nixpkgs.nixlore.dev>
References: <424852@nixpkgs.nixlore.dev> <424852.rc2687933501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424852#discussion_r2688161125
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-x1038/package.nix b/pkgs/by-name/ro/rollo-x1038/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +  buildInputs = [
> +    cups
> +  ];
> +  makeFlags = [
> +    "CUPS_SERVERBIN=$(out)/lib/cups"
> +    "CUPS_DATADIR=$(out)/share/cups"
> +    "CUPS_SERVERROOT=$(out)/etc/cups"

Idk I just copied the make flags from the script.
