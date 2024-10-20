From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aicommit2: init at 2.1.5
Date: Sun, 20 Oct 2024 18:34:34 +0000
Message-ID: <329349.rc1807919339@nixpkgs.nixlore.dev>
In-Reply-To: <329349.rc1763730142@nixpkgs.nixlore.dev>
References: <329349@nixpkgs.nixlore.dev> <329349.rc1763730142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329349#discussion_r1807919339
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aicommit2/package.nix b/pkgs/by-name/ai/aicommit2/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    repo = "aicommit2";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-WKegxSnw7YgSa0H0pxhQws9MgYa08x3F/Q5MIePnTY4=";
> +  };
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-Bdwskm81i6dleC/w/zK5iKbMIwBUhCp36sll+Ei5Wd4=";

Please rebase and regenerate hashes.

See https://github.com/NixOS/nixpkgs/pull/349093#issuecomment-2421873637
