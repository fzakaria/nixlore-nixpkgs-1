From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyinstaller: init at 6.8.0, with dependencies
Date: Tue, 16 Jul 2024 13:34:35 +0000
Message-ID: <319604.rc1679410665@nixpkgs.nixlore.dev>
In-Reply-To: <319604.patch.99d791681bf2@nixpkgs.nixlore.dev>
References: <319604@nixpkgs.nixlore.dev> <319604.patch.99d791681bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319604#discussion_r1679410665
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinstaller/default.nix b/pkgs/development/python-modules/pyinstaller/default.nix

How about moving `pkgs/by-name/py/pyinstaller/package.nix`? I think it is an application, not a library.
Or does it need to be installed along with other Python libraries?
