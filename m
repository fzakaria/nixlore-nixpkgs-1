From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Thu, 01 Aug 2024 13:42:07 +0000
Message-ID: <331384.c2263087883@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#issuecomment-2263087883
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked locally by running `nix-build --arg pkgs "import ./. {}" ./lib/tests/release.nix` and indeed the failure in https://gist.github.com/GrahamcOfBorg/3552cb4663303e0afaefaf3fec69050f comes from the `ifList` branch. I commented those two lines out and the test pass. Still trying to figure out what's going on.
