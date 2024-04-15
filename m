From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 17:56:15 +0000
Message-ID: <303846.rc1566233044@nixpkgs.nixlore.dev>
In-Reply-To: <303846.rc1566225364@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev> <303846.rc1566225364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#discussion_r1566233044
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -26,6 +27,7 @@ python3.pkgs.buildPythonApplication rec {
>      rich
>      setuptools
>      toybox
> +    xlib

Xlib seems to be a dependency now:
![image](https://github.com/NixOS/nixpkgs/assets/39011842/0b1d136f-41d0-4d5e-aca4-3c9ebdbc6ff7)
