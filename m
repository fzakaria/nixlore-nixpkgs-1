From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Sat, 29 Jun 2024 21:52:30 +0000
Message-ID: <309100.rc1660023009@nixpkgs.nixlore.dev>
In-Reply-To: <309100.rc1658478413@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.rc1658478413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1660023009
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    nativeBuildInputs = [
> +      jq
> +      moreutils
> +      pnpm_8
> +      cacert
> +    ];
> +
> +    # https://github.com/NixOS/nixpkgs/blob/de80f1eeac3152c5bbfb1f8891b6414d526bfc54/pkgs/by-name/po/pot/package.nix#L54

Yes, this is a link to where I found the previous code, but it doesn't need to be there and doesn't help explain the code, so I'll remove it.
