From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-python-client: init at 0.21.5
Date: Mon, 23 Sep 2024 22:06:46 +0000
Message-ID: <337741.rc1772286565@nixpkgs.nixlore.dev>
In-Reply-To: <337741.patch.011d8d754b32@nixpkgs.nixlore.dev>
References: <337741@nixpkgs.nixlore.dev> <337741.patch.011d8d754b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337741#discussion_r1772286565
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi-python-client/package.nix b/pkgs/by-name/op/openapi-python-client/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  version = "0.21.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    inherit version;
> +    owner = "openapi-generators";
> +    repo = "openapi-python-client";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

Avoids tag/branch mismatch.
