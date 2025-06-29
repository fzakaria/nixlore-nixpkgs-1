From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Sun, 29 Jun 2025 10:03:18 +0000
Message-ID: <420887.rc2173695179@nixpkgs.nixlore.dev>
In-Reply-To: <420887.rc2173574080@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev> <420887.rc2173574080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#discussion_r2173695179
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
> @@ -9,18 +9,19 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "unicode";

I was forced to change the package name, because "unicode" seems somehow a reserved word and did not work. therefore it is "unicode-paracode" (had no other idea). The python package name is "unicode".
