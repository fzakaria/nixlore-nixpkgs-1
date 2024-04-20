From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edfbrowser: init at 2.05
Date: Sat, 20 Apr 2024 14:59:48 +0000
Message-ID: <277155.c2067698983@nixpkgs.nixlore.dev>
In-Reply-To: <277155@nixpkgs.nixlore.dev>
References: <277155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277155#issuecomment-2067698983
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgs/by-name cannot be used for qt5 packages using qt5.callPackage.
> Changing the package definition to work with the top-level callPackage would reduce overridability.

The Qt documentation has changed accordingly: https://nixos.org/manual/nixpkgs/unstable/#qt-default-nix
