From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teams-for-linux: 1.4.27 -> 1.9.5
Date: Thu, 29 Aug 2024 02:29:26 +0000
Message-ID: <337868.rc1735488093@nixpkgs.nixlore.dev>
In-Reply-To: <337868.patch.3ff5f76c247c@nixpkgs.nixlore.dev>
References: <337868@nixpkgs.nixlore.dev> <337868.patch.3ff5f76c247c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337868#discussion_r1735488093
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "teams-for-linux";
> +  version = "1.9.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "IsmaelMartinez";
> +    repo = "teams-for-linux";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
