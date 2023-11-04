From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.40.4 -> unstable-2023-11-02 (security)
Date: Sat, 04 Nov 2023 07:38:13 +0000
Message-ID: <265024.rc1382349791@nixpkgs.nixlore.dev>
In-Reply-To: <265024.rc1381915410@nixpkgs.nixlore.dev>
References: <265024@nixpkgs.nixlore.dev> <265024.rc1381915410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265024#discussion_r1382349791
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-cursed/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-cursed/default.nix
> @@ -25,6 +25,8 @@ python3.pkgs.buildPythonApplication rec {
>      emoji
>      notify-py
>      urwid-readline
> +    setuptools

The package is import pkg_resource from setuptools, does setting `pyproject` fix this?
