From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config-store: init at 1.0.0
Date: Mon, 09 Dec 2024 23:36:55 +0000
Message-ID: <363701.rc1876912539@nixpkgs.nixlore.dev>
In-Reply-To: <363701.patch.dfdeb3f86c4c@nixpkgs.nixlore.dev>
References: <363701@nixpkgs.nixlore.dev> <363701.patch.dfdeb3f86c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363701#discussion_r1876912539
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/config-store/package.nix b/pkgs/by-name/co/config-store/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "config-store";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "DOD-101";
> +    repo = pname;

```suggestion
    repo = "config-store";
```
See https://github.com/NixOS/nixpkgs/issues/277994
