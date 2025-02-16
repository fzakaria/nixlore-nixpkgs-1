From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic: move to pkgs/by-name
Date: Sun, 16 Feb 2025 09:12:03 +0000
Message-ID: <382520.c2661335535@nixpkgs.nixlore.dev>
In-Reply-To: <382520@nixpkgs.nixlore.dev>
References: <382520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382520#issuecomment-2661335535
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We actually do not need `pkgs/by-name/te/tectonic-unwrapped/tests.nix`so it can be dropped (I see that the same file is already added at `pkgs/by-name/te/tectonic/tests.nix`). This will make the diff even smaller.

You are correct! Just fixed that in the last force push.
