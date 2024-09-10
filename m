From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Tue, 10 Sep 2024 17:50:46 +0000
Message-ID: <341043.c2341596625@nixpkgs.nixlore.dev>
In-Reply-To: <341043@nixpkgs.nixlore.dev>
References: <341043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341043#issuecomment-2341596625
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have I understood correctly that this does not occur on `master`? The specific commit hash I referenced is where `nixos-unstable-small` is at at the time of writing, hence why I used it. Perhaps this is caused by a since fixed issue with another package and we can consider this resolved. I will try rebuilding once `nixos-unstable-small` catches up a bit and close this if openscad builds then, unless we find the cause first and can say for sure that this is fixed, of course.
