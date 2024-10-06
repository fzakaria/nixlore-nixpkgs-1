From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: 1.9.1 -> 2.0.0
Date: Sun, 06 Oct 2024 08:23:46 +0000
Message-ID: <343413.c2395345975@nixpkgs.nixlore.dev>
In-Reply-To: <343413@nixpkgs.nixlore.dev>
References: <343413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343413#issuecomment-2395345975
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openjdk 21 is too old for sparrow, it does not compile with it.
I can't find openjdk 23 in `pkgs/top-level/all-packages.nix` to try if it is compatible with sparrow.
Is it normal?
