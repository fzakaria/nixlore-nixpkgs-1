From: "Noah765" <Noah765@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rinf_cli: init at 8.8.1
Date: Mon, 01 Sep 2025 19:24:21 +0000
Message-ID: <413223.rc2314494663@nixpkgs.nixlore.dev>
In-Reply-To: <413223.rc2314111820@nixpkgs.nixlore.dev>
References: <413223@nixpkgs.nixlore.dev> <413223.rc2314111820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413223#discussion_r2314494663
X-GitHub-Login: Noah765
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rinf_cli/package.nix b/pkgs/by-name/ri/rinf_cli/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-iqTXEab38UUQuNVQmEiRNZHjLxhXk1rIA1ih9U5beHo=";
> +
> +  meta = {
> +    mainProgram = "rinf";
> +    description = "Rust for native business logic, Flutter for flexible and beautiful GUI";
> +    homepage = "https://rinf.cunarist.com";

Done
