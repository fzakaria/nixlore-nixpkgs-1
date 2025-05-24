From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger-fmt: init at 0.2.8
Date: Sat, 24 May 2025 13:30:01 +0000
Message-ID: <410425.rc2105821927@nixpkgs.nixlore.dev>
In-Reply-To: <410425.patch.40fd893e23c0@nixpkgs.nixlore.dev>
References: <410425@nixpkgs.nixlore.dev> <410425.patch.40fd893e23c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410425#discussion_r2105821927
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hl/hledger-fmt/package.nix b/pkgs/by-name/hl/hledger-fmt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-yv8qaFlUmixtiJGlKqmzTVv5WHV+GvTwPI0Naihioco=";
> +
> +  meta = {
> +    homepage = "https://github.com/mondeja/hledger-fmt";
> +    description = "An opinionated hledger's journal files formatter";

```suggestion
    description = "Opinionated hledger's journal files formatter";
```
