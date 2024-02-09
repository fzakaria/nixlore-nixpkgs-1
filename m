From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neoteroi-mkdocs: init at 1.0.4
Date: Fri, 09 Feb 2024 05:49:47 +0000
Message-ID: <285561.rc1483889406@nixpkgs.nixlore.dev>
In-Reply-To: <285561.patch.352a41f7ce01@nixpkgs.nixlore.dev>
References: <285561@nixpkgs.nixlore.dev> <285561.patch.352a41f7ce01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285561#discussion_r1483889406
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/essentials/default.nix b/pkgs/development/python-modules/essentials/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Neoteroi";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-WMHjBVkeSoQ4Naj1U7Bg9j2hcoErH1dx00BPKiom9T4=";
> +  };
> +
> +  buildInputs = [ setuptools ];

```suggestion
  nativeBuildInputs = [ setuptools ];
```
