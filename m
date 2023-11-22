From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxtune: init at r5054
Date: Wed, 22 Nov 2023 14:04:42 +0000
Message-ID: <265519.c1822836223@nixpkgs.nixlore.dev>
In-Reply-To: <265519@nixpkgs.nixlore.dev>
References: <265519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265519#issuecomment-1822836223
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: 
- Rebased (darn it is hard to track my changes with this, sorry... not really sure the best way to work with github here)
- Moved to pkgs/by-name
- Enabled flac, mp3, vorbis by default (it's already a big package, might as well add this functionality)
- Followed @pbsds review suggestions (build hooks, substituteInPlace instead of sed, nix-update)
- Regarding nix-update... I didn't know that existed, thanks! However, it doesn't support bitbucket! Hopefully that will change soon => https://github.com/Mic92/nix-update/pull/208 ;-) Also noticed I can't use "refs/tags" syntax for rev with nix-update.
