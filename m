From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.basedmypy: init at 2.8.1
Date: Mon, 23 Dec 2024 02:58:45 +0000
Message-ID: <364818.rc1895186093@nixpkgs.nixlore.dev>
In-Reply-To: <364818@nixpkgs.nixlore.dev>
References: <364818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364818#discussion_r1895186093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/basedmypy/unpin-types-setuptools.patch b/pkgs/development/python-modules/basedmypy/unpin-types-setuptools.patch

Please use postPatch with substituteInPlace to avoid rebasing the patch
