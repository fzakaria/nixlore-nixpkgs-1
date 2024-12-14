From: "lilioid" <lilioid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: add options to supply secrets to connection profiles based on secret files
Date: Sat, 14 Dec 2024 11:09:59 +0000
Message-ID: <352960.rc1885031455@nixpkgs.nixlore.dev>
In-Reply-To: <352960.rc1859277951@nixpkgs.nixlore.dev>
References: <352960@nixpkgs.nixlore.dev> <352960.rc1859277951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352960#discussion_r1885031455
X-GitHub-Login: lilioid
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

yes it actually is. i've changed it now :)
