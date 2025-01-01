From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix cross build for various python packages
Date: Wed, 01 Jan 2025 05:45:31 +0000
Message-ID: <369631.rc1900327033@nixpkgs.nixlore.dev>
In-Reply-To: <369631.rc1900100343@nixpkgs.nixlore.dev>
References: <369631@nixpkgs.nixlore.dev> <369631.rc1900100343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369631#discussion_r1900327033
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contourpy/default.nix b/pkgs/development/python-modules/contourpy/default.nix

Happy new year!
fixed it + added missing test dependency `wurlitzer` + added pytest-xdist
