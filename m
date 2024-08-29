From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustlings: init at 6.2.0
Date: Thu, 29 Aug 2024 15:49:38 +0000
Message-ID: <334610.rc1736549406@nixpkgs.nixlore.dev>
In-Reply-To: <334610.rc1735497891@nixpkgs.nixlore.dev>
References: <334610@nixpkgs.nixlore.dev> <334610.rc1735497891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334610#discussion_r1736549406
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustlings/package.nix b/pkgs/by-name/ru/rustlings/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      ]
> +    }
> +  '';
> +
> +  meta = {
> +    description = "Explore the Rust programming language and learn more about it while doing exercises";
> +    homepage = "https://rustlings.cool/";
> +    changelog = "https://github.com/rust-lang/rustlings/releases/tag/v${version}";

Note that that discussion is still up to debate and either way would have been fine.
