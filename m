From: "adamjhf" <adamjhf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.28 -> 0.2.35
Date: Tue, 03 Jun 2025 09:31:01 +0000
Message-ID: <409736.rc2123272635@nixpkgs.nixlore.dev>
In-Reply-To: <409736.rc2122281427@nixpkgs.nixlore.dev>
References: <409736@nixpkgs.nixlore.dev> <409736.rc2122281427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409736#discussion_r2123272635
X-GitHub-Login: adamjhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-leptos/package.nix b/pkgs/by-name/ca/cargo-leptos/package.nix
> @@ -1,21 +1,37 @@
> [...]
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-Da9ei4yAOfhSQmQgrUDZCmMeJXTfGnYhI1+L0JT/ECs=";
> +  cargoHash = "sha256-O/JyB47UP6rLeAG1rt1dXhaKfZ71QPg7qAeciHAvrAk=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];

Darwin fails without either of these for me.
