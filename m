From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Mon, 07 Jul 2025 15:02:31 +0000
Message-ID: <422909.rc2190351066@nixpkgs.nixlore.dev>
In-Reply-To: <422909.rc2188741553@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev> <422909.rc2188741553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#discussion_r2190351066
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/spam-filter.nix b/pkgs/by-name/st/stalwart-mail/spam-filter.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Spam Filter Rules";

Thanks. I'll incorporate your suggestions.

Concerning naming:
https://github.com/stalwartlabs/stalwart/commit/9cf2863a8e39bf6f386f17597849d8e842a7d137
> "Stalwart Mail Server is now just Stalwart"

I would guess they're possibly going to update the spam-filters README.
