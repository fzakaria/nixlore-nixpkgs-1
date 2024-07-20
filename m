From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Sat, 20 Jul 2024 14:55:17 +0000
Message-ID: <328247.rc1685461168@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1685461168
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/0000-ptxas-disable-version-key-for-non-cuda-targets.patch b/pkgs/development/python-modules/triton/0000-ptxas-disable-version-key-for-non-cuda-targets.patch

`pkgs/development/python-modules/triton/0000-ptxas-disable-version-key-for-non-cuda-targets.patch` used to uncontaminate the hashes in the jit cache. The new patch does something different, much more like the deleted `./0000-dont-download-ptxas.patch`; the latter is to be applied unconditionally, as elaborated in the comments
