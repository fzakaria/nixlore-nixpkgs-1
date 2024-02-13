From: "ecklf" <ecklf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plow: init at 1.3.1
Date: Tue, 13 Feb 2024 20:28:30 +0000
Message-ID: <288643.rc1488535709@nixpkgs.nixlore.dev>
In-Reply-To: <288643.rc1488507202@nixpkgs.nixlore.dev>
References: <288643@nixpkgs.nixlore.dev> <288643.rc1488507202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288643#discussion_r1488535709
X-GitHub-Login: ecklf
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

How do I obtain this? Is this correct?

```
nix-prefetch-github --rev refs/tags/v1.3.1 six-ddc plow
{
    "owner": "six-ddc",
    "repo": "plow",
    "rev": "343b7510ccfa477d9c0f3d9aeeaa0834e118c44a",
    "hash": "sha256-TynFq7e4MtZlA5SmGMybhmCVw67yHYgZWffQjuyhTDA="
}
```
