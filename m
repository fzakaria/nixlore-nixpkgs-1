From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gowall: init at 0.1.5
Date: Mon, 05 Aug 2024 07:12:12 +0000
Message-ID: <332409.rc1703644431@nixpkgs.nixlore.dev>
In-Reply-To: <332409.patch.de378c8df827@nixpkgs.nixlore.dev>
References: <332409@nixpkgs.nixlore.dev> <332409.patch.de378c8df827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332409#discussion_r1703644431
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gowall/package.nix b/pkgs/by-name/go/gowall/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-4h7vRu1aqCGccKx2UiLSFNloqf22QUml4BHkKzzdwYA=";
> +  };
> +
> +  vendorHash = "sha256-jNx4ehew+IBx7M6ey/rT0vb53+9OBVYSEDJv8JWfZIw=";
> +
> +  meta = {
> +    description = "Tool to convert a Wallpaper's color scheme / palette";
> +    homepage = "https://github.com/Achno/gowall";

```suggestion
    homepage = "https://github.com/Achno/gowall";
    changelog = "https://github.com/Achno/gowall/releases/tag/v${version}"
```
