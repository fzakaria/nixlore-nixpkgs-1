From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-gg: init at 0.1.1
Date: Thu, 16 Jan 2025 02:56:32 +0000
Message-ID: <374196.rc1917594677@nixpkgs.nixlore.dev>
In-Reply-To: <374196.patch.426eb62a5d91@nixpkgs.nixlore.dev>
References: <374196@nixpkgs.nixlore.dev> <374196.patch.426eb62a5d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374196#discussion_r1917594677
X-GitHub-Login: DeeUnderscore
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

```suggestion
    homepage = "https://gitlab.scd31.com/stephen/cargo-gg";
```
