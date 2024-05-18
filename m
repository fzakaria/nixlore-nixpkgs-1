From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wildcard: init at 0.3.3
Date: Sat, 18 May 2024 04:49:30 +0000
Message-ID: <312389.rc1605673897@nixpkgs.nixlore.dev>
In-Reply-To: <312389.patch.9da0212bad67@nixpkgs.nixlore.dev>
References: <312389@nixpkgs.nixlore.dev> <312389.patch.9da0212bad67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312389#discussion_r1605673897
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wildcard/package.nix b/pkgs/by-name/wi/wildcard/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    description = "Test your regular expressions";
> +    longDescription = ''
> +      Wildcard gives you a nice and simple to use interface to test/practice regular expressions.
> +    '';
> +    homepage = "https://gitlab.gnome.org/World/Wildcard";
> +    downloadPage = "https://gitlab.gnome.org/World/Wildcard/-/releases/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [];

You don't want to add yourself to maintainers? (See `maintainers/maintainer-list.nix`) first
