From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxmarks: init at 2.1.0
Date: Fri, 18 Oct 2024 22:31:01 +0000
Message-ID: <349592.rc1807068789@nixpkgs.nixlore.dev>
In-Reply-To: <349592.patch.cf9c82a24236@nixpkgs.nixlore.dev>
References: <349592@nixpkgs.nixlore.dev> <349592.patch.cf9c82a24236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349592#discussion_r1807068789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxmarks/package.nix b/pkgs/by-name/fo/foxmarks/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "foxmarks";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "zer0-x";
> +    repo = pname;

```suggestion
    repo = "foxmarks";
```
