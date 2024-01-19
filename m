From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirula: 1.0.0 -> unstable-2023-09-02
Date: Fri, 19 Jan 2024 21:16:14 +0000
Message-ID: <281963.rc1459786036@nixpkgs.nixlore.dev>
In-Reply-To: <281963.patch.7d6f8855c9a9@nixpkgs.nixlore.dev>
References: <281963@nixpkgs.nixlore.dev> <281963.patch.7d6f8855c9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281963#discussion_r1459786036
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sirula/default.nix b/pkgs/tools/wayland/sirula/default.nix
> @@ -8,18 +9,27 @@
> [...]
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "osstrtools-0.2.2" = "sha256-Co4pcikfN4vtIVK7ZsRGCWMAhMJWNNVZe/AdN1nMlmQ=";
> +    };
> +  };
> +
> +  cargoSha256 = lib.fakeSha256;

```suggestion
```
this is not needed.
