From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-gg: init at 0.1.1
Date: Thu, 16 Jan 2025 03:18:06 +0000
Message-ID: <374196.rc1917609019@nixpkgs.nixlore.dev>
In-Reply-To: <374196.rc1917594677@nixpkgs.nixlore.dev>
References: <374196@nixpkgs.nixlore.dev> <374196.rc1917594677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374196#discussion_r1917609019
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-gg/package.nix b/pkgs/by-name/ca/cargo-gg/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-WVjM7z6blk4CBO3FpzXfiiopu/lsTnzt2XnreLizMKM=";
> +
> +  meta = with lib; {
> +    description = "Cargo wrapper that calls you a good girl if your commands succeed (but only after they fail)";
> +    mainProgram = "cargo-gg";
> +    homepage = "https://gitlab.scd31.cm/stephen/cargo-gg";

oops, I need sleep. fixed though!
