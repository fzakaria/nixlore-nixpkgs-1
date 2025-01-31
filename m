From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tivars: init at 0.9.2
Date: Fri, 31 Jan 2025 13:40:01 +0000
Message-ID: <371840.rc1937337991@nixpkgs.nixlore.dev>
In-Reply-To: <371840.rc1936825411@nixpkgs.nixlore.dev>
References: <371840@nixpkgs.nixlore.dev> <371840.rc1936825411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371840#discussion_r1937337991
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tivars/default.nix b/pkgs/development/python-modules/tivars/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "tivars" ];
> +

```
Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: tivars
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform darwin -- Python 3.12.8, pytest-8.3.3, pluggy-1.5.0
       > rootdir: /private/tmp/nix-build-python3.12-tivars-0.9.2.drv-0/tivars-0.9.2
       > configfile: pyproject.toml
       > collected 0 items                                                              
       >
       > ============================ no tests ran in 0.01s =============================
       For full logs, run 'nix log /nix/store/gcy3qv0v0a90kw9gsrra64bkqrb9s8pw-python3.12-tivars-0.9.2.drv'.
```
