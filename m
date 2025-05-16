From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pygame{,-ce}: migrate to sdl2-compat
Date: Fri, 16 May 2025 21:52:38 +0000
Message-ID: <407732.c2887737731@nixpkgs.nixlore.dev>
In-Reply-To: <407732@nixpkgs.nixlore.dev>
References: <407732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407732#issuecomment-2887737731
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `gym` and `gymnasium` fails with `pygame.error: No available video device`, thats where all the 30 failures come from. Not sure how one would fix those, but those do seem to work on master.
