From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] overwitch, nixos/overwitch: init at 1.0
Date: Mon, 29 Apr 2024 23:50:01 +0000
Message-ID: <269278.rc1583948354@nixpkgs.nixlore.dev>
In-Reply-To: <269278.patch.3598ec3b65dd@nixpkgs.nixlore.dev>
References: <269278@nixpkgs.nixlore.dev> <269278.patch.3598ec3b65dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269278#discussion_r1583948354
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/overwitch/default.nix b/pkgs/applications/audio/overwitch/default.nix
> @@ -0,0 +1,64 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, libtool
> +, libusb

```suggestion
, libusb1
```
I think this would fix the Hydra problem.
