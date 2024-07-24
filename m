From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whool: init at 1.0.1
Date: Wed, 24 Jul 2024 08:58:00 +0000
Message-ID: <327887.rc1689406571@nixpkgs.nixlore.dev>
In-Reply-To: <327887.patch.d7b8d5f1ed80@nixpkgs.nixlore.dev>
References: <327887@nixpkgs.nixlore.dev> <327887.patch.d7b8d5f1ed80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327887#discussion_r1689406571
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whool/default.nix b/pkgs/development/python-modules/whool/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "1.0.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "sbidoul";
> +    repo = pname;

```suggestion
    repo = "whool";
```
