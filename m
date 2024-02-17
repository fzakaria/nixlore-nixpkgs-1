From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lexilang: init at 1.0.1
Date: Sat, 17 Feb 2024 14:40:50 +0000
Message-ID: <281850.rc1493346478@nixpkgs.nixlore.dev>
In-Reply-To: <281850.patch.df1a3263407a@nixpkgs.nixlore.dev>
References: <281850@nixpkgs.nixlore.dev> <281850.patch.df1a3263407a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281850#discussion_r1493346478
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lexilang/default.nix b/pkgs/development/python-modules/lexilang/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "LexiLang";
> +  version = "1.0.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "LibreTranslate";
> +    repo = pname;

```suggestion
    repo = "LexiLang";
```
