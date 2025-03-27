From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretls: init at 3.8.1
Date: Thu, 27 Mar 2025 18:43:29 +0000
Message-ID: <393761.rc2017429889@nixpkgs.nixlore.dev>
In-Reply-To: <393761.patch.1e71d05f752c@nixpkgs.nixlore.dev>
References: <393761@nixpkgs.nixlore.dev> <393761.patch.1e71d05f752c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393761#discussion_r2017429889
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretls/package.nix b/pkgs/by-name/li/libretls/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "libretls";
> +  version = version;
> +
> +  src = fetchgit {
> +    url = "https://git.causal.agency/libretls";
> +    tag = version;
> +    sha256 = "0xn1ds9d56hf3k723m31gmna0zyy5d0hz7zkiz4gp4ffrfzvsnvh";

```suggestion
    hash = "sha256-cFu9v8vOkfvIj/OfD0Er3n+gbH1h1CHOHA6a0pJuwXY=";
```

SRI hashes are preferred
