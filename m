From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] world-wall-clock: init at 0.1.4
Date: Tue, 23 Apr 2024 16:11:48 +0000
Message-ID: <306171.c2072839769@nixpkgs.nixlore.dev>
In-Reply-To: <306171@nixpkgs.nixlore.dev>
References: <306171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306171#issuecomment-2072839769
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that packages like these are now supposed to be declared in the `pkgs/by-name` filetree, so I added a commit to move it there instead of linking to `pkgs/applications/misc` filetree from the top-level `all-packages.nix`.
