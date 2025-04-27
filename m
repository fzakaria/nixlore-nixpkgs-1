From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail-enterprise: init at 0.11.7
Date: Sun, 27 Apr 2025 16:38:15 +0000
Message-ID: <402286.rc2062673220@nixpkgs.nixlore.dev>
In-Reply-To: <402286@nixpkgs.nixlore.dev>
References: <402286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402286#discussion_r2062673220
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1164,6 +1164,13 @@ lib.mapAttrs mkLicense (
> [...]
>      };
>  
> +    sel = {
> +      fullName = "Stalwart Enterprise License 1.0 (SELv1) Agreement";
> +      url = "https://github.com/stalwartlabs/mail-server/blob/main/LICENSES/LicenseRef-SEL.txt";
> +      free = false;
> +      redistributable = false;
> +    };

Given that this is a bespoke license for a single package, would it make more sense to just inline it? Otherwise these are going to end up being most of licenses.nix.
