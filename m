From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use a shell script for native `emulator`
Date: Tue, 19 Nov 2024 18:02:43 +0000
Message-ID: <357309.c2486400261@nixpkgs.nixlore.dev>
In-Reply-To: <357309@nixpkgs.nixlore.dev>
References: <357309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357309#issuecomment-2486400261
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, discussion on previous PRs imply to me that moving the emulator stuff out of `lib` is meant to happen and it seems like a good idea to me, but not a job I feel like taking on right now. Really the systems stuff as a whole should not be in there. Agreed that the `__bootPackages` stuff is unpleasant.
