From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: add options to supply secrets to connection profiles based on secret files
Date: Tue, 26 Nov 2024 21:58:43 +0000
Message-ID: <352960.rc1859277951@nixpkgs.nixlore.dev>
In-Reply-To: <352960.patch.904ffed79ecc@nixpkgs.nixlore.dev>
References: <352960@nixpkgs.nixlore.dev> <352960.patch.904ffed79ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352960#discussion_r1859277951
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nm-file-secret-agent/package.nix b/pkgs/by-name/nm/nm-file-secret-agent/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "lilioid";
> +    repo = "nm-file-secret-agent";
> +    rev = "v${version}";
> +    hash = "sha256-5L4bhf6nsINZD+oINC1f71P2cebPG7bzDYtlsU8UMMk=";
> +  };
> +  cargoHash = "sha256-SlYz55hc9HEueN7AYVpqadxQjI0hERcdQSJ7rEPnbVE=";
> +  nativeBuildInputs = [ pkg-config ];
> +  env = {

Why is not it enough to add dbus to `buildInputs`?
