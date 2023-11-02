From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert NetworkManager to 1.42.8
Date: Thu, 02 Nov 2023 09:42:29 +0000
Message-ID: <263985.c1790389381@nixpkgs.nixlore.dev>
In-Reply-To: <263985@nixpkgs.nixlore.dev>
References: <263985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263985#issuecomment-1790389381
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot say I love the idea of potentially breaking the module as a workaround for this, and would much rather we ship 1.42.x for 23.11 - I'm not sure what all the consequences would be, but this seems like a lot to find out so close to release. The revert is safer.

I assume going back to 1.44.x asap after branch off is going to be quite irritating for KDE users on Nix though, with there being 4 more months before Plasma 6 releases. I'm not sure what the right call is there, since it's not a bug in NM but in Plasma/Qt, but that's gonna matter more a month from now and not today.
