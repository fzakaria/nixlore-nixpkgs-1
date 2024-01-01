From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Mon, 01 Jan 2024 17:18:16 +0000
Message-ID: <278003.c1873407167@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#issuecomment-1873407167
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think RFC140 is there yet. You need to add `callPackage` into https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix. Try to keep sorta-alphabetic, although it is already a mess.

And commit subject/PR title will be `python3.pkgs.pysqlite3: init at 0.5.2`. Tooling, including `nixpkgs-review` is using commit subject as guidance on what to build/rebuild.
