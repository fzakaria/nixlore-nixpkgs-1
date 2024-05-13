From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{pxml,cadquery,globre,cryptacular,pathlib}, cq-editor: remove
Date: Mon, 13 May 2024 15:01:17 +0000
Message-ID: <311201.rc1598628920@nixpkgs.nixlore.dev>
In-Reply-To: <311201.patch.43f2f9392de5@nixpkgs.nixlore.dev>
References: <311201@nixpkgs.nixlore.dev> <311201.patch.43f2f9392de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311201#discussion_r1598628920
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlbag/default.nix b/pkgs/development/python-modules/sqlbag/default.nix

Fails to build against the current flask version, so setting it broken is appropriate.
