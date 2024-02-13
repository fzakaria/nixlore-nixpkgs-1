From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plow: init at 1.3.1
Date: Tue, 13 Feb 2024 19:59:10 +0000
Message-ID: <288643.rc1488507202@nixpkgs.nixlore.dev>
In-Reply-To: <288643.patch.1122f5381433@nixpkgs.nixlore.dev>
References: <288643@nixpkgs.nixlore.dev> <288643.patch.1122f5381433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288643#discussion_r1488507202
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plow/package.nix b/pkgs/by-name/pl/plow/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildGoModule rec {
> +  pname = "plow";
> +  version = "1.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "six-ddc";
> +    repo = "plow";
> +    rev = "c48d821994dbf216e35ea0108232840801952f13";

```suggestion
    rev = "refs/tags/v${version}";
```
The commit doesn't correspond to the tag.
