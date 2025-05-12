From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail-enterprise: init at 0.11.7
Date: Mon, 12 May 2025 11:27:44 +0000
Message-ID: <402286.rc2084469905@nixpkgs.nixlore.dev>
In-Reply-To: <402286.rc2062673220@nixpkgs.nixlore.dev>
References: <402286@nixpkgs.nixlore.dev> <402286.rc2062673220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402286#discussion_r2084469905
X-GitHub-Login: xanderio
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

Done
