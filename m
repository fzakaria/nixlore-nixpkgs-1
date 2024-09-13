From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unicodeit: init at 0.7.5
Date: Fri, 13 Sep 2024 07:16:08 +0000
Message-ID: <341370.rc1758309359@nixpkgs.nixlore.dev>
In-Reply-To: <341370.rc1758029046@nixpkgs.nixlore.dev>
References: <341370@nixpkgs.nixlore.dev> <341370.rc1758029046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341370#discussion_r1758309359
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicodeit/default.nix b/pkgs/development/python-modules/unicodeit/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  build-system = [ setuptools ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [
> +    "unicodeit"
> +    "unicodeit.cli"
> +  ];
> +

I did, on line 33:
```nix
  nativeCheckInputs = [ pytestCheckHook ];
```
