From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-vanity-keygen: init at 0.0.7
Date: Sun, 21 Jan 2024 08:36:26 +0000
Message-ID: <282164.rc1460755261@nixpkgs.nixlore.dev>
In-Reply-To: <282164.patch.d1be19dd3ae7@nixpkgs.nixlore.dev>
References: <282164@nixpkgs.nixlore.dev> <282164.patch.d1be19dd3ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282164#discussion_r1460755261
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireguard-vanity-keygen/package.nix b/pkgs/by-name/wi/wireguard-vanity-keygen/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-+q6l2531APm67JqvFNQb4Zj5pyWnHgncwxcgWNiBCJw=";
> +  };
> +
> +  vendorHash = "sha256-F3AoN8NgXjePy7MmI8jzLDxaIZBCfOPRbe0ZYmt6vm8=";
> +
> +  ldflags = [ "-s" "-w" "-X main.appVersion=${version}" ];
> +
> +  meta = with lib; {

Missing meta.mainProgram attribute, and sort them alphabetically please.
