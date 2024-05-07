From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipetools: init at 1.1.0
Date: Tue, 07 May 2024 03:05:44 +0000
Message-ID: <309716.rc1591756484@nixpkgs.nixlore.dev>
In-Reply-To: <309716.patch.031f89ddf3b2@nixpkgs.nixlore.dev>
References: <309716@nixpkgs.nixlore.dev> <309716.patch.031f89ddf3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309716#discussion_r1591756484
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipetools/default.nix b/pkgs/development/python-modules/pipetools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = pname;
> +    rev = "6cba9fadab07a16fd85eed16d5cffc609f84c62b";
> +    hash = "sha256-BoZFePQCQfz1dkct5p/WQLuXoNX3eLcnKf3Mf0fG6u8=";
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
