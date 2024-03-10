From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawd: init at 1.1.1
Date: Sun, 10 Mar 2024 13:31:14 +0000
Message-ID: <294723.rc1518852617@nixpkgs.nixlore.dev>
In-Reply-To: <294723@nixpkgs.nixlore.dev>
References: <294723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294723#discussion_r1518852617
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gawd/package.nix b/pkgs/by-name/ga/gawd/package.nix

If you plan to use it as a library it needs to go into `pkgs/development/python-modules` and use `buildPythonPackage` instead.
