From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-lint: init at 0.3.0
Date: Wed, 25 Jun 2025 11:12:45 +0000
Message-ID: <419837.rc2166457993@nixpkgs.nixlore.dev>
In-Reply-To: <419837.patch.097ccc54f01e@nixpkgs.nixlore.dev>
References: <419837@nixpkgs.nixlore.dev> <419837.patch.097ccc54f01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419837#discussion_r2166457993
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-lint/package.nix b/pkgs/by-name/pr/protoc-gen-lint/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "protoc-gen-lint";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-8+fPkXmigP8ZqcFGCnw1KZhJQcahDjKnZUJ1eqaHhs0=";
> +  };
> +
> +  vendorHash = null;
> +
> +  meta = with lib; {

mainProgram ?
