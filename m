From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-tui: init at 0.4.0
Date: Tue, 12 Mar 2024 21:03:28 +0000
Message-ID: <295239.rc1522112732@nixpkgs.nixlore.dev>
In-Reply-To: <295239.patch.ea29671f76c4@nixpkgs.nixlore.dev>
References: <295239@nixpkgs.nixlore.dev> <295239.patch.ea29671f76c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295239#discussion_r1522112732
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi-tui/package.nix b/pkgs/by-name/op/openapi-tui/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "openapi-tui";
> +    rev = version;
> +    hash = "sha256-7xkjlX3+/hdVN2PXoiXbouSoMLy0Qe8uMRlPHWJO5Ts=";
> +  };
> +
> +  cargoHash = "sha256-U8TOms8C7vV64OKKdJhMAoOha9s2lBqfBWU7pyZ0h/s=";
> +
> +  meta = with lib; {

Missing `meta.mainProgram`.
