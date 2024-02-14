From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Wed, 14 Feb 2024 18:31:00 +0000
Message-ID: <288829.rc1489902206@nixpkgs.nixlore.dev>
In-Reply-To: <288829.rc1489878965@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev> <288829.rc1489878965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1489902206
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/test_cuda.py b/pkgs/development/python-modules/jaxlib/test_cuda.py

Is GPU access possible in `passthru.tests`?
