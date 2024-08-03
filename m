From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Sat, 03 Aug 2024 13:24:06 +0000
Message-ID: <323927.rc1702766098@nixpkgs.nixlore.dev>
In-Reply-To: <323927@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1702766098
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +python3.pkgs.buildPythonPackage rec {
> +  pname = "grep-ast";
> +  version = "3cf6200";
> +
> +  src = fetchFromGitHub {
> +    owner = "paul-gauthier";
> +    repo = "grep-ast";
> +    rev = version;

```suggestion
    rev = "3cf620091364e95e501fa2fd1125cc9fae7971e5";
```
please use the _full_ commit hash
