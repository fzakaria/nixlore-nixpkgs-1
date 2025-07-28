From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: seems to try and launch /usr/bin/umu-run
Date: Mon, 28 Jul 2025 09:54:50 +0000
Message-ID: <424418.c3126459780@nixpkgs.nixlore.dev>
In-Reply-To: <424418@nixpkgs.nixlore.dev>
References: <424418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424418#issuecomment-3126459780
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual issue is addressed by #428815, which is now merged.  Watch https://nixpk.gs/pr-tracker.html?pr=428815 to see when it makes it into `nixos-unstable`.  Unfortunately, the required changes are too major to backport.  (I would recommend tracking `nixos-unstable` for gaming on NixOS, anyway.)
