From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todds: init at 0.4.1
Date: Sun, 01 Jun 2025 20:48:45 +0000
Message-ID: <413001.rc2119579101@nixpkgs.nixlore.dev>
In-Reply-To: <413001.patch.aace24d3f69f@nixpkgs.nixlore.dev>
References: <413001@nixpkgs.nixlore.dev> <413001.patch.aace24d3f69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413001#discussion_r2119579101
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todds/package.nix b/pkgs/by-name/to/todds/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  boost,
> +  fmt,
> +  hyperscan,
> +  opencv,
> +  tbb_2021_11,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

The `finalAttrs` pattern is now recommended as it makes overriding easier for users.
