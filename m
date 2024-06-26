From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: 4.9.4-unstable-2024-05-28 -> 4.9.5
Date: Wed, 26 Jun 2024 21:19:56 +0000
Message-ID: <322688.rc1655537022@nixpkgs.nixlore.dev>
In-Reply-To: <322688.patch.75b45fc1d7eb@nixpkgs.nixlore.dev>
References: <322688@nixpkgs.nixlore.dev> <322688.patch.75b45fc1d7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322688#discussion_r1655537022
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
> @@ -51,18 +51,22 @@ let
>      xdg-user-dirs

`usbutils` and `xdg-user-dirs` should be removed from this list, they are both in the second list.
```suggestion
```
