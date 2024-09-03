From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: init at 5.16.1
Date: Tue, 03 Sep 2024 04:31:26 +0000
Message-ID: <338744.rc1741411548@nixpkgs.nixlore.dev>
In-Reply-To: <338744.rc1741397419@nixpkgs.nixlore.dev>
References: <338744@nixpkgs.nixlore.dev> <338744.rc1741397419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338744#discussion_r1741411548
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  ];
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit pname version src;
> +    hash = "sha256-oxx/z3dSnOwEhINU9nRIlw1kv6XvJnSFGKykW0ZxzwI=";
> +  };
> +
> +  ELECTRON_SKIP_BINARY_DOWNLOAD = 1;

I will fix that.
Out of curiosity, is there a difference between writing it directly in the derivation and putting it in env?
