From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Sun, 29 Jun 2025 02:08:15 +0000
Message-ID: <420887.rc2173574080@nixpkgs.nixlore.dev>
In-Reply-To: <420887.patch.71798e6078cf@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev> <420887.patch.71798e6078cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#discussion_r2173574080
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
> @@ -9,18 +9,19 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "unicode";

Should this be
```suggestion
  pname = "unicode-paracode";
```
?
