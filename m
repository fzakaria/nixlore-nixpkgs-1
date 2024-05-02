From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jikken: init at 0.7.1
Date: Thu, 02 May 2024 13:44:03 +0000
Message-ID: <305885.rc1587662893@nixpkgs.nixlore.dev>
In-Reply-To: <305885.patch.f83c48b2c768@nixpkgs.nixlore.dev>
References: <305885@nixpkgs.nixlore.dev> <305885.patch.f83c48b2c768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305885#discussion_r1587662893
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jikken/package.nix b/pkgs/by-name/ji/jikken/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.IOKit
> +      darwin.apple_sdk.frameworks.Security
> +    ];
> +
> +  meta = with lib; {
> +    description = "A powerful, source control friendly REST API testing toolkit";
> +    homepage = "https://github.com/jikkenio/jikken";

```suggestion
    homepage = "https://jikken.io/";
```
according to their readme
