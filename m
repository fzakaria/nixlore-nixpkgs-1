From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tombl: init at 0.2.3
Date: Thu, 30 Jan 2025 17:33:26 +0000
Message-ID: <378056.rc1936009145@nixpkgs.nixlore.dev>
In-Reply-To: <378056.patch.60d17e0b5b17@nixpkgs.nixlore.dev>
References: <378056@nixpkgs.nixlore.dev> <378056.patch.60d17e0b5b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378056#discussion_r1936009145
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tombl/package.nix b/pkgs/by-name/to/tombl/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-A3zdDzmwX2gdTLLWnUGeiqY1R5PBKZRmEHdIi1Uveaw=";
> +
> +  meta = {
> +    description = "Easily query TOML files from bash";
> +    homepage = "https://github.com/snyball/tombl";

```suggestion
    homepage = "https://github.com/snyball/tombl";
    changelog = "https://github.com/snyball/tombl/releases/tag/v${version}";
```
