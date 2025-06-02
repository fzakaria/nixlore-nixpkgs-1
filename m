From: "adamjhf" <adamjhf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.28 -> 0.2.35
Date: Mon, 02 Jun 2025 22:32:28 +0000
Message-ID: <409736.rc2122275801@nixpkgs.nixlore.dev>
In-Reply-To: <409736.rc2122249751@nixpkgs.nixlore.dev>
References: <409736@nixpkgs.nixlore.dev> <409736.rc2122249751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409736#discussion_r2122275801
X-GitHub-Login: adamjhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-leptos/package.nix b/pkgs/by-name/ca/cargo-leptos/package.nix
> @@ -1,26 +1,40 @@
> [...]
> -  cargoHash = "sha256-Da9ei4yAOfhSQmQgrUDZCmMeJXTfGnYhI1+L0JT/ECs=";
> +  cargoHash = "sha256-O/JyB47UP6rLeAG1rt1dXhaKfZ71QPg7qAeciHAvrAk=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  OPENSSL_NO_VENDOR = 1;

Thanks, but pkg-config and openssl required on darwin too.
