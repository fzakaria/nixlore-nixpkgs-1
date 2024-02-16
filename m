From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lexilang: init at 1.0.1
Date: Fri, 16 Feb 2024 20:06:36 +0000
Message-ID: <281850.rc1492936719@nixpkgs.nixlore.dev>
In-Reply-To: <281850.rc1492898397@nixpkgs.nixlore.dev>
References: <281850@nixpkgs.nixlore.dev> <281850.rc1492898397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281850#discussion_r1492936719
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lexilang/default.nix b/pkgs/development/python-modules/lexilang/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-QAKJZRc29GssiLX2q9oRr5SYfaTDDrlk7EELiMxWiSU";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  doCheck = false;

I couldn't find out reason for error:
```
python3.11-LexiLang> Running phase: pytestCheckPhase
python3.11-LexiLang> Executing pytestCheckPhase
python3.11-LexiLang> ============================= test session starts ==============================
python3.11-LexiLang> platform linux -- Python 3.11.7, pytest-7.4.3, pluggy-1.3.0
python3.11-LexiLang> rootdir: /build/LexiLang-1.0.1
python3.11-LexiLang> collected 0 items
python3.11-LexiLang> ============================ no tests ran in 0.01s =============================
python3.11-LexiLang> /nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function context
```
