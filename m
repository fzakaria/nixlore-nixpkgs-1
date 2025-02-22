From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvim-dbee: build manually instead of using luarocks package
Date: Sat, 22 Feb 2025 00:34:00 +0000
Message-ID: <383940.rc1966349991@nixpkgs.nixlore.dev>
In-Reply-To: <383940.rc1965557351@nixpkgs.nixlore.dev>
References: <383940@nixpkgs.nixlore.dev> <383940.rc1965557351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383940#discussion_r1966349991
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  version = "0.1.9";
> +  src = fetchFromGitHub {
> +    owner = "kndndrj";
> +    repo = "nvim-dbee";
> +    tag = "v${version}";
> +    hash = "sha256-AOime4vG0NFcUvsd9Iw5SxR7WaeCsoCRU6h5+vSkt4M=";
> +  };
> +  dbee-lib = buildGoModule {

Yes, but here at least, it's more a binary/executable than a `lib`rary, no?
