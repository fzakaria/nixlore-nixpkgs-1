From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Wed, 28 May 2025 06:06:13 +0000
Message-ID: <403417.rc2111003038@nixpkgs.nixlore.dev>
In-Reply-To: <403417.rc2109181549@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev> <403417.rc2109181549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#discussion_r2111003038
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/korrect/package.nix b/pkgs/by-name/ko/korrect/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +  cargoHash = "sha256-WP03Gv+Nai834xurVzdzV4uLA8fT/lbdu4zGWUgDKJo=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

TIL, thanks for sharing the link.
