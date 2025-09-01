From: "Noah765" <Noah765@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rinf_cli: init at 8.8.1
Date: Mon, 01 Sep 2025 19:25:49 +0000
Message-ID: <413223.rc2314495857@nixpkgs.nixlore.dev>
In-Reply-To: <413223.rc2314123625@nixpkgs.nixlore.dev>
References: <413223@nixpkgs.nixlore.dev> <413223.rc2314123625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413223#discussion_r2314495857
X-GitHub-Login: Noah765
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rinf_cli/package.nix b/pkgs/by-name/ri/rinf_cli/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-IUeo8B6cjJRvOomTbr9NX6JVeQrO0aRlmLaYDivUqJE=";
> +  };
> +
> +  cargoHash = "sha256-iqTXEab38UUQuNVQmEiRNZHjLxhXk1rIA1ih9U5beHo=";
> +
> +  meta = {
> +    mainProgram = "rinf";
> +    description = "Rust for native business logic, Flutter for flexible and beautiful GUI";

Done
