From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.allantools: init at 2024.06
Date: Tue, 10 Jun 2025 14:21:11 +0000
Message-ID: <415492.rc2138041008@nixpkgs.nixlore.dev>
In-Reply-To: <415492.patch.585d6757bce1@nixpkgs.nixlore.dev>
References: <415492@nixpkgs.nixlore.dev> <415492.patch.585d6757bce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415492#discussion_r2138041008
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/allantools/default.nix b/pkgs/development/python-modules/allantools/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "aewallin";
> +    repo = "allantools";
> +    rev = version;

```suggestion
    tag = version;
```
