From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-lint: init at 0.3.0
Date: Thu, 26 Jun 2025 23:24:07 +0000
Message-ID: <419837.rc2170250541@nixpkgs.nixlore.dev>
In-Reply-To: <419837.patch.097ccc54f01e@nixpkgs.nixlore.dev>
References: <419837@nixpkgs.nixlore.dev> <419837.patch.097ccc54f01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419837#discussion_r2170250541
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-lint/package.nix b/pkgs/by-name/pr/protoc-gen-lint/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-8+fPkXmigP8ZqcFGCnw1KZhJQcahDjKnZUJ1eqaHhs0=";
> +  };
> +
> +  vendorHash = null;
> +
> +  meta = {
> +    description = "Plug-in for Google's Protocol Buffers compiler to check .proto files for style violations";
> +    homepage = "https://github.com/ckaznocha/protoc-gen-lint";

```suggestion
    homepage = "https://github.com/ckaznocha/protoc-gen-lint";
    changelog = "https://github.com/ckaznocha/protoc-gen-lint/releases/tag/v${finalAttrs.version}";
```
