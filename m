From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyme: init at 1.5.0
Date: Mon, 23 Oct 2023 20:32:39 +0000
Message-ID: <263017.rc1369236027@nixpkgs.nixlore.dev>
In-Reply-To: <263017.patch.a3ba0010c0b2@nixpkgs.nixlore.dev>
References: <263017@nixpkgs.nixlore.dev> <263017.patch.a3ba0010c0b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263017#discussion_r1369236027
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyme/package.nix b/pkgs/by-name/cy/cyme/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "cyme";
> +  version = "1.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tuna-f1sh";
> +    repo = "cyme";
> +    rev = "v${version}";
> +    sha256 = "sha256-UXh97pHJ9wa/xSslHLB7WVDwLKJYvLPgmPX8RvKrsTI=";

```suggestion
    hash = "sha256-UXh97pHJ9wa/xSslHLB7WVDwLKJYvLPgmPX8RvKrsTI=";
```
