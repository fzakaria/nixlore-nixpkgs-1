From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-streamdeck: init at 0.9.0
Date: Mon, 06 Jan 2025 18:12:25 +0000
Message-ID: <371284.rc1904479175@nixpkgs.nixlore.dev>
In-Reply-To: <371284.rc1903438316@nixpkgs.nixlore.dev>
References: <371284@nixpkgs.nixlore.dev> <371284.rc1903438316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371284#discussion_r1904479175
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-streamdeck/package.nix b/pkgs/by-name/ru/rust-streamdeck/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ryankurte";
> +    repo = "rust-streamdeck";
> +    rev = "v${version}";
> +    hash = "sha256-9FuTnRQHKYJzMqhhgyTVq2R+drn4HAr3GDNjQgc3r+w=";
> +  };
> +
> +  postPatch = ''

I'm not sure exactly what to look for, looking for `Cargo.lock` gave examples identical to mine (i.e. like in the doc).
