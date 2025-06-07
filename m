From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ly: 1.0.3 -> 1.1.0
Date: Sat, 07 Jun 2025 16:40:21 +0000
Message-ID: <414490.rc2133980727@nixpkgs.nixlore.dev>
In-Reply-To: <414490.patch.17260c31264e@nixpkgs.nixlore.dev>
References: <414490@nixpkgs.nixlore.dev> <414490.patch.17260c31264e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414490#discussion_r2133980727
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
> @@ -1,29 +1,30 @@
> [...]
> -    owner = "fairyglade";
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "AnErrupTion";
>      repo = "ly";
> -    rev = "v1.0.3";
> -    hash = "sha256-TsEn0kH7j4myjjgwHnbOUmIZjHn8A1d/7IjamoWxpXQ=";
> +    rev = "v1.1.0";

```suggestion
    tag = "v${finalAttrs.version}";
```
