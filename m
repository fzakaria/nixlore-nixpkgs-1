From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shottr: init at 1.8.1
Date: Mon, 02 Jun 2025 11:37:58 +0000
Message-ID: <375010.rc2120883611@nixpkgs.nixlore.dev>
In-Reply-To: <375010.patch.74dcbe1cee27@nixpkgs.nixlore.dev>
References: <375010@nixpkgs.nixlore.dev> <375010.patch.74dcbe1cee27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375010#discussion_r2120883611
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shottr/package.nix b/pkgs/by-name/sh/shottr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +        | pup 'a[href*="Shottr-"] attr{href}' \
> +        | sed -E 's|/dl/Shottr-||' \
> +        | sed -E 's|\.dmg||')"
> +      update-source-version shottr "$version"
> +    '';
> +  });
> +
> +  meta = {

no `meta.mainProgram` ?
