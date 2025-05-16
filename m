From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbrr: init at 1.11.0
Date: Fri, 16 May 2025 19:28:41 +0000
Message-ID: <407691.rc2093575819@nixpkgs.nixlore.dev>
In-Reply-To: <407691.patch.2c83accecfa8@nixpkgs.nixlore.dev>
References: <407691@nixpkgs.nixlore.dev> <407691.patch.2c83accecfa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407691#discussion_r2093575819
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkbrr/package.nix b/pkgs/by-name/mk/mkbrr/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "A tool to create, modify and inspect torrent files. Fast";
> +    homepage = "https://github.com/autobrr/mkbrr";
> +    license = lib.licenses.gpl2Only;

Where is it documented to be GPL2+? The [`LICENSE`](https://github.com/autobrr/mkbrr/blob/main/LICENSE) does not say `or later`.
