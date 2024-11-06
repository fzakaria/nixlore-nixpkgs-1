From: "cameronfyfe" <cameronfyfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-risczero: 0.17.0 -> 1.1.2
Date: Wed, 06 Nov 2024 21:15:14 +0000
Message-ID: <353953.rc1831718891@nixpkgs.nixlore.dev>
In-Reply-To: <353953.patch.20a0bfb3aefd@nixpkgs.nixlore.dev>
References: <353953@nixpkgs.nixlore.dev> <353953.patch.20a0bfb3aefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353953#discussion_r1831718891
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-risczero/package.nix b/pkgs/by-name/ca/cargo-risczero/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-YZ3yhj1VLxl3Fg/yWhqrZXxIQ7oK6Gdo0NU39oDvoo8=";
> +  };
> +
> +  src-recuresion-hash = "28e4eeff7a8f73d27408d99a1e3e8842c79a5f4353e5117ec0b7ffaa7c193612"; # That is from cargoDeps/risc0-circuit-recursion/build.rs
> +
> +  src-recuresion = fetchurl {
> +    url = "https://risc0-artifacts.s3.us-west-2.amazonaws.com/zkr/${src-recuresion-hash}.zip";

```suggestion
    url = "https://risc0-artifacts.s3.us-west-2.amazonaws.com/zkr/${src-recursion-hash}.zip";
```
