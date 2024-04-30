From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ki: init at 0-unstable-2023-11-08
Date: Tue, 30 Apr 2024 20:13:14 +0000
Message-ID: <301701.rc1585475680@nixpkgs.nixlore.dev>
In-Reply-To: <301701.rc1580057751@nixpkgs.nixlore.dev>
References: <301701@nixpkgs.nixlore.dev> <301701.rc1580057751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301701#discussion_r1585475680
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ki/default.nix b/pkgs/development/python-modules/ki/default.nix
> @@ -0,0 +1,75 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pythonOlder
> +, anki
> +, cmake
> +, python3

I don't know if it already exists in the documentation and I just missed it, but I only found a reference to this rule in the following release note:

[When adding new or updating current Python libraries, the expressions should be put in separate files in `pkgs/development/python-modules` and called from `python-packages.nix`.](https://github.com/NixOS/nixpkgs/blob/7e151ba98012d774bcc1d1b6a1ccb3a7f94fd865/nixos/doc/manual/release-notes/rl-1703.section.md?plain=1#L293)

As for the requested change, I'm going to resolve the conversation since I'm packaging this tool as an application now.
