From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] containers.*.config.nixpkgs: use `host.pkgs.stdenv.hostPlatform`
Date: Sun, 25 Aug 2024 12:39:04 +0000
Message-ID: <335660.c2308817658@nixpkgs.nixlore.dev>
In-Reply-To: <335660@nixpkgs.nixlore.dev>
References: <335660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335660#issuecomment-2308817658
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the ofborg cluster still can't handle multi-`system` derivation graphs, and they're somewhat redundant anyway, so it's fine.
