From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirula: 1.0.0 -> unstable-2023-09-02
Date: Sat, 20 Jan 2024 01:19:59 +0000
Message-ID: <281963.rc1460115551@nixpkgs.nixlore.dev>
In-Reply-To: <281963.patch.7d6f8855c9a9@nixpkgs.nixlore.dev>
References: <281963@nixpkgs.nixlore.dev> <281963.patch.7d6f8855c9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281963#discussion_r1460115551
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sirula/default.nix b/pkgs/tools/wayland/sirula/default.nix
> @@ -8,18 +9,27 @@
> [...]
> +  };
> +
> +  cargoSha256 = lib.fakeSha256;
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];

Would be nice to either not do this, or put it in a different cleanup commit to keep the diff clean.
