From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: Build as a standalone without Python
Date: Tue, 07 Jan 2025 17:05:45 +0000
Message-ID: <358029.rc1905794399@nixpkgs.nixlore.dev>
In-Reply-To: <358029.rc1896887742@nixpkgs.nixlore.dev>
References: <358029@nixpkgs.nixlore.dev> <358029.rc1896887742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358029#discussion_r1905794399
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruff/default.nix b/pkgs/development/python-modules/ruff/default.nix
> @@ -0,0 +1,28 @@
> +{
> +  buildPythonPackage,
> +  pkgs,

```suggestion
  ruff,
```
