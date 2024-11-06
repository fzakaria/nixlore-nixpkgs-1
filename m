From: "cameronfyfe" <cameronfyfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-risczero: 0.17.0 -> 1.1.2
Date: Wed, 06 Nov 2024 21:14:46 +0000
Message-ID: <353953.rc1831717731@nixpkgs.nixlore.dev>
In-Reply-To: <353953.patch.20a0bfb3aefd@nixpkgs.nixlore.dev>
References: <353953@nixpkgs.nixlore.dev> <353953.patch.20a0bfb3aefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353953#discussion_r1831717731
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-risczero/package.nix b/pkgs/by-name/ca/cargo-risczero/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  src-recuresion = fetchurl {
> +    url = "https://risc0-artifacts.s3.us-west-2.amazonaws.com/zkr/${src-recuresion-hash}.zip";
> +    hash = "sha256-KOTu/3qPc9J0CNmaHj6IQseaX0NT5RF+wLf/qnwZNhI="; # This hash should be the same as src-recuresion-hash
> +  };
> +
> +  env = {
> +    RECURSION_SRC_PATH = src-recuresion;

```suggestion
    RECURSION_SRC_PATH = src-recursion;
```
