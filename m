From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.omemo: init at 1.2.0, python3Packages.twomemo: init at 1.1.0, python3Packages.oldmemo: init at 1.1.0
Date: Fri, 16 May 2025 12:55:14 +0000
Message-ID: <407423.rc2092995047@nixpkgs.nixlore.dev>
In-Reply-To: <407423.patch.11ef0602b0a7@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev> <407423.patch.11ef0602b0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423#discussion_r2092995047
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twomemo/default.nix b/pkgs/development/python-modules/twomemo/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    omemo
> +    x3dh
> +    xeddsa
> +    protobuf
> +    typing-extensions
> +  ];
> +
> +  optional-dependencies = [

```suggestion
  optional-dependencies.xml = [
```
