From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azurite: init at 3.31.0
Date: Mon, 24 Jun 2024 16:42:12 +0000
Message-ID: <322187.rc1651330903@nixpkgs.nixlore.dev>
In-Reply-To: <322187.r2136295807@nixpkgs.nixlore.dev>
References: <322187@nixpkgs.nixlore.dev> <322187.r2136295807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322187#discussion_r1651330903
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azurite.nix b/pkgs/by-name/az/azurite.nix
> @@ -0,0 +1,32 @@
> [...]
> +  npmDepsHash = "sha256-+ptjsz2MDIB/aqu4UxkBLCcehtamFdmswNUsHs23LuE=";
> +
> +  nativeBuildInputs = [ pkg-config python3 ];
> +  buildInputs = [ libsecret ];
> +
> +  meta = {
> +    description = "An open source Azure Storage API compatible server";
> +    homepage = "https://github.com/Azure/Azurite";

```suggestion
    homepage = "https://github.com/Azure/Azurite";
    changelog = "https://github.com/Azure/Azurite/releases/tag/v${version}";
```
