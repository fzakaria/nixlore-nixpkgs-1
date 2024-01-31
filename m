From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fjo: init at 0.3.5
Date: Wed, 31 Jan 2024 11:59:59 +0000
Message-ID: <285250.rc1472723110@nixpkgs.nixlore.dev>
In-Reply-To: <285250.patch.dfb2be18eda3@nixpkgs.nixlore.dev>
References: <285250@nixpkgs.nixlore.dev> <285250.patch.dfb2be18eda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285250#discussion_r1472723110
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fj/fjo/package.nix b/pkgs/by-name/fj/fjo/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-2G/TdajAqKiSoTL5FnukfS/eHkTNaGOj9EFpKsdb02k=";
> +
> +  buildInputs = [ openssl ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = src.meta // {

Is there anything interesting on src.meta worthy of merge?
