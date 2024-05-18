From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wildcard: init at 0.3.3
Date: Sat, 18 May 2024 07:47:39 +0000
Message-ID: <312389.rc1605696042@nixpkgs.nixlore.dev>
In-Reply-To: <312389.rc1605673897@nixpkgs.nixlore.dev>
References: <312389@nixpkgs.nixlore.dev> <312389.rc1605673897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312389#discussion_r1605696042
X-GitHub-Login: ASHGOLDOFFICIAL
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

I've only began learning nix and packaging, so I think I don't have enough experience to actually maintain a package. So, no, I don't want to add myself to maintainers (not now at least).
