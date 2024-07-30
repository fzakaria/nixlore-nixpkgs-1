From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kikit
Date: Tue, 30 Jul 2024 23:06:02 +0000
Message-ID: <325220.c2259346479@nixpkgs.nixlore.dev>
In-Reply-To: <325220@nixpkgs.nixlore.dev>
References: <325220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325220#issuecomment-2259346479
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wxpython` is related to https://github.com/NixOS/nixpkgs/pull/326142
Thought even if it is fixed `shapely_1_8` still does not build according to hydra:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python312Packages.shapely_1_8.x86_64-linux
so `kikit` will not either.
