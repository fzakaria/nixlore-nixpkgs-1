From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pynvml: 11.5.3 -> 12.0.0
Date: Sat, 25 Jan 2025 13:20:34 +0000
Message-ID: <375418.rc1929541725@nixpkgs.nixlore.dev>
In-Reply-To: <375418.patch.4d8cc5512d84@nixpkgs.nixlore.dev>
References: <375418@nixpkgs.nixlore.dev> <375418.patch.4d8cc5512d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375418#discussion_r1929541725
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynvml/0001-locate-libnvidia-ml.so.1-on-NixOS.patch b/pkgs/development/python-modules/pynvml/0001-locate-libnvidia-ml.so.1-on-NixOS.patch

So the patch is no longer required because it's in `nvidia-ml-py`?

> Routine update, but this package is now essentially a "metapackage" wrapping python312Packages.nvidia-ml-py
