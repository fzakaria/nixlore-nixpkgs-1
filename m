From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyinstaller: init at 6.8.0, with dependencies
Date: Tue, 16 Jul 2024 13:44:59 +0000
Message-ID: <319604.rc1679433088@nixpkgs.nixlore.dev>
In-Reply-To: <319604.rc1679410665@nixpkgs.nixlore.dev>
References: <319604@nixpkgs.nixlore.dev> <319604.rc1679410665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319604#discussion_r1679433088
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinstaller/default.nix b/pkgs/development/python-modules/pyinstaller/default.nix

I've thought about it, but it contains a bunch of smaller `pyi_*` libraries (particularly `pyi_splash`) that someone might want to use. So I thought it might be better to just leave it in python modules. Should I make an alias of some sort?
