From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Sat, 14 Sep 2024 19:22:54 +0000
Message-ID: <341831.c2351117047@nixpkgs.nixlore.dev>
In-Reply-To: <341831@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#issuecomment-2351117047
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the controversial overrides and added an exception in `pkgs/top-level/release-lib.nix`.
I guess this is what @emilazy is proposing we should be doing instead.
