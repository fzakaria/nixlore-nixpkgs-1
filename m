From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: remove deprecations up until 24.11
Date: Fri, 22 Nov 2024 17:28:08 +0000
Message-ID: <356732.c2494374039@nixpkgs.nixlore.dev>
In-Reply-To: <356732@nixpkgs.nixlore.dev>
References: <356732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356732#issuecomment-2494374039
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that if we don’t merge this for 24.11 we ought to at least update the error messages to say 25.05, which seems worse than just getting it done with. There seemed to be consensus in the release management room on Matrix that removing obsolete/insecure stuff is okay up until release as long as it’s not adding additional risk for Nixpkgs itself. I’m personally inclined to merge + backport this; the release has been delayed another week because of having to restart the `staging-next-24.11` cycle anyway.
