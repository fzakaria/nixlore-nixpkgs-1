From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playdate-sdk: init at 3.1.0
Date: Fri, 17 Jul 2026 06:39:39 +0000
Message-ID: <320806.c4999771691@nixpkgs.nixlore.dev>
In-Reply-To: <320806@nixpkgs.nixlore.dev>
References: <320806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320806#issuecomment-4999771691
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interested in this again, rebased to master and update to 3.1.0

After trying to get around the limitation that we **must** have the SDK in a writable location for the simulator to work, I've decided to copy it into XDG_DATA_HOME via a wrapper script

This is inspired by the approach done in this repo: https://github.com/headblockhead/nix-playdatesdk

Edit: Removed steam-run and fixed file open/er portal thing not working
