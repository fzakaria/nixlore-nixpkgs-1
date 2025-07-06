From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-statuses: init at 0.3.1
Date: Sun, 06 Jul 2025 09:31:49 +0000
Message-ID: <422885.rc2188130715@nixpkgs.nixlore.dev>
In-Reply-To: <422885.patch.07b4778c42d7@nixpkgs.nixlore.dev>
References: <422885@nixpkgs.nixlore.dev> <422885.patch.07b4778c42d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422885#discussion_r2188130715
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-statuses/package.nix b/pkgs/by-name/gi/git-statuses/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/bircni/git-statuses/commit/8bc32d1bd47d2a9e48f1408a9137213bae925912.patch";
> +      hash = "sha256-JNWsv0DjwrSbMu/j2+XMoZKgvB1OgUA3b2BNuZTM/cA=";
> +      revert = true;
> +    })
> +  ];
> +
> +  # Needed to get openssl-sys to use pkg-config.

What is this supposed to mean?
