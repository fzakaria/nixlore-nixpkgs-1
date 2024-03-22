From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.dbglib: init at 0.3.0
Date: Fri, 22 Mar 2024 01:39:56 +0000
Message-ID: <297892.rc1534935634@nixpkgs.nixlore.dev>
In-Reply-To: <297892.patch.7946aeee7a7c@nixpkgs.nixlore.dev>
References: <297892@nixpkgs.nixlore.dev> <297892.patch.7946aeee7a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297892#discussion_r1534935634
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbglib/default.nix b/pkgs/development/python-modules/dbglib/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pythonImportsCheck = [
> +    "dbglib"
> +  ];
> +  meta = with lib; {
> +    mainProgram = "dbglib";
> +    homepage = "https://github.com/savioxavier/dbglib/";
> +    license = licenses.mit;
> +    maintainers = "JetpackJackson";

```suggestion
    maintainers = [ maintainers.jetpackjackson ];
```
