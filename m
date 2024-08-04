From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tproxy: init at 0.8.1
Date: Sun, 04 Aug 2024 14:23:37 +0000
Message-ID: <297045.rc1703227333@nixpkgs.nixlore.dev>
In-Reply-To: <297045.patch.f1eb2f7892ff@nixpkgs.nixlore.dev>
References: <297045@nixpkgs.nixlore.dev> <297045.patch.f1eb2f7892ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297045#discussion_r1703227333
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tproxy/package.nix b/pkgs/by-name/tp/tproxy/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "CLI tool to proxy and analyze TCP connections";
> +    homepage = "https://github.com/kevwan/tproxy";
> +    changelog = "https://github.com/kevwan/tproxy/releases/tag/v${version}";

As far as remember, @Pandapip1 commented that parameterized links are discouraged because they are fragile - if a future version string changes to the `0-unstable-YYYYMMDD` format, then this link would break.
