From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-lint: init at 0.3.0
Date: Fri, 27 Jun 2025 11:53:43 +0000
Message-ID: <419837.rc2171788157@nixpkgs.nixlore.dev>
In-Reply-To: <419837.rc2170250541@nixpkgs.nixlore.dev>
References: <419837@nixpkgs.nixlore.dev> <419837.rc2170250541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419837#discussion_r2171788157
X-GitHub-Login: 06kellyjac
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

For a basic go program the r-ryantm bot or `nix-update` will update it just fine without passthru.nix-update-script. No special git tags to skip over for AFAIK.

For this program there's no version output.
