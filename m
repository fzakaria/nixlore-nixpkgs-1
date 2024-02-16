From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python311Packages.pandantic: init at 0.3.0
Date: Fri, 16 Feb 2024 10:14:28 +0000
Message-ID: <289147.rc1492242002@nixpkgs.nixlore.dev>
In-Reply-To: <289147@nixpkgs.nixlore.dev>
References: <289147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289147#discussion_r1492242002
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandantic/default.nix b/pkgs/development/python-modules/pandantic/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "wesselhuising";
> +    repo = "pandantic";
> +    rev = "f0d749459876a17bd5db53a69ffdfe3bbfc197f5";

Upstream tags their releases, see https://github.com/wesselhuising/pandantic/tags

```suggestion
    rev = "rev = "refs/tags/${version}";";
```
