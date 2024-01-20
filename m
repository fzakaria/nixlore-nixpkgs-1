From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-vanity-keygen: init at 0.0.7
Date: Sat, 20 Jan 2024 00:25:02 +0000
Message-ID: <282164.rc1460075440@nixpkgs.nixlore.dev>
In-Reply-To: <282164.patch.d1be19dd3ae7@nixpkgs.nixlore.dev>
References: <282164@nixpkgs.nixlore.dev> <282164.patch.d1be19dd3ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282164#discussion_r1460075440
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireguard-vanity-keygen/package.nix b/pkgs/by-name/wi/wireguard-vanity-keygen/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "wireguard-vanity-keygen";
> +    rev = "${version}";
> +    hash = "sha256-+q6l2531APm67JqvFNQb4Zj5pyWnHgncwxcgWNiBCJw=";
> +  };
> +
> +  vendorHash = "sha256-F3AoN8NgXjePy7MmI8jzLDxaIZBCfOPRbe0ZYmt6vm8=";
> +
> +  ldflags = [ "-s" "-w" ];

```suggestion
  ldflags = [ "-s" "-w" "-X main.appVersion=${version}" ];
```
