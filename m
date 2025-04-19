From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.wikidiff2: init at 1.14.1
Date: Sat, 19 Apr 2025 08:16:29 +0000
Message-ID: <399874.rc2051428354@nixpkgs.nixlore.dev>
In-Reply-To: <399874.patch.f86ce3b32897@nixpkgs.nixlore.dev>
References: <399874@nixpkgs.nixlore.dev> <399874.patch.f86ce3b32897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399874#discussion_r2051428354
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/wikidiff2/default.nix b/pkgs/development/php-packages/wikidiff2/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    tag = version;
> +    hash = "sha256-UTOfLXv2QWdjThxfrPQDLB8Mqo4js6LzOKXePivdp9k=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libthai ];
> +
> +  meta = with lib; {

Just like the other PR, remove `with lib;`
