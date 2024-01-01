From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mu-editor: init at 1.1.0-alpha.2
Date: Mon, 01 Jan 2024 19:40:24 +0000
Message-ID: <277443.rc1439076023@nixpkgs.nixlore.dev>
In-Reply-To: <277443.patch.4c69b5837916@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev> <277443.patch.4c69b5837916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443#discussion_r1439076023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nudatus/default.nix b/pkgs/development/python-modules/nudatus/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    wheel
> +  ];
> +
> +  pythonImportsCheck = [ "nudatus" ];
> +
> +  meta = with lib; {
> +    description = "Strip comments from scripts, intended for use with MicroPython and other storage constrained environments";
> +    homepage = "https://pypi.org/project/nudatus";

```suggestion
    homepage = "https://github.com/zanderbrown/nudatus";
```
