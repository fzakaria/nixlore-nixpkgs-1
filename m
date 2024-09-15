From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potentially deprecate or change source for Duckstation due to License Change
Date: Sun, 15 Sep 2024 17:04:31 +0000
Message-ID: <341915.c2351680151@nixpkgs.nixlore.dev>
In-Reply-To: <341915@nixpkgs.nixlore.dev>
References: <341915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341915#issuecomment-2351680151
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Emily meant that, in order to comply with the GPL, we technically must prominently state that we "modified" the licensed code because building a binary counts as a derivative work in the current western copyright system and the GPL requires all derivative works to carry "prominent notices" of modifications.

Yes, but also the derivative work must retain the copyright/warranty notice and GPL text, and we don’t currently copy licence files. This is something I’d like to work on, preferably with as much automation as possible, but obviously it’s pretty thankless work and we rely on general FOSS community goodwill as a package distribution.

I don’t think it’s a problem for our Nix expressions, although it’s possible that a court could look askance at shipping software that can only be used by violating other people’s copyright (so at least in the case of DuckStation I’d be wary given the maintainer’s established stance on packages violating the GPL). I think our patches, as derivative works of the upstream projects that we don’t MIT‐license, may be a source of chronic licence violations, though…
