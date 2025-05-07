From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.urwid-satext: init at 0.8.0-unstable-2023-04-08
Date: Wed, 07 May 2025 14:19:46 +0000
Message-ID: <404373.rc2077747863@nixpkgs.nixlore.dev>
In-Reply-To: <404373.patch.d65dcb5da828@nixpkgs.nixlore.dev>
References: <404373@nixpkgs.nixlore.dev> <404373.patch.d65dcb5da828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404373#discussion_r2077747863
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18493,6 +18493,8 @@ self: super: with self; {
>  
>    urwid-readline = callPackage ../development/python-modules/urwid-readline { };
>  
> +  urwid-satext = callPackage ../development/python-modules/urwid { };

This is calling the wrong package:

```suggestion
  urwid-satext = callPackage ../development/python-modules/urwid-satext { };
```
