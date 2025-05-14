From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Wed, 14 May 2025 20:35:29 +0000
Message-ID: <402220.rc2089703505@nixpkgs.nixlore.dev>
In-Reply-To: <402220.patch.eb409aa6ff0c@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev> <402220.patch.eb409aa6ff0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#discussion_r2089703505
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +  pyproject = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "Faugus";
> +    repo = "faugus-launcher";
> +    tag = version;
> +    hash = "sha256-s3E28LHqdjnKO+BvKSBeuF+bOXPv/d2/+2G5U4rP+iA=";

```suggestion
    hash = "sha256-gCU45Dw9v0RTejQCEHoaC9Vuu1lEU+Wjf+CrWDRvZ6U=";
```
