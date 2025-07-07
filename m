From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Mon, 07 Jul 2025 20:42:00 +0000
Message-ID: <422909.rc2190977783@nixpkgs.nixlore.dev>
In-Reply-To: <422909.rc2190172393@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev> <422909.rc2190172393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#discussion_r2190977783
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/spam-filter.nix b/pkgs/by-name/st/stalwart-mail/spam-filter.nix
> @@ -0,0 +1,43 @@
> [...]
> +    description = "Spam Filter Rules";
> +    homepage = "https://github.com/stalwartlabs/spam-filter";
> +    changelog = "https://github.com/stalwartlabs/spam-filter/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [ norpol ];

Commited this + adjusted the webmail sub-package to do the same.
