From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Thu, 08 May 2025 06:47:48 +0000
Message-ID: <405028.rc2079016028@nixpkgs.nixlore.dev>
In-Reply-To: <405028.rc2078782817@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.rc2078782817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2079016028
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
> @@ -1,28 +1,136 @@
> [...]
> +            Exec=artisan %U
> +            TryExec=artisan
> +            Icon=artisan
> +            Terminal=false
> +            Type=Application
> +            Categories=Utility;
> +            MimeType=application/x-artisan-alog;application/x-artisan-alrm;application/x-artisan-apal;application/x-artisan-aset;application/x-artisan-wg;application/x-artisan-athm;
> +            EOF

Looks like that. Very strange how makeWrapper seems to be executed anyhow, otherwise artisan shouldn't run
