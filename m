From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Thu, 11 Jul 2024 16:21:47 +0000
Message-ID: <308283.c2223358000@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2223358000
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though it's a lot of work (I started fixing and verifiying some packages myself, but no bulk effort), I think grinding through may be the best way to just get it done. I do wonder if it may be worthwhile to make a function/alias for this specific conditional in this specific case, to make it easier to grep/change in case it is decided that we do want a different check/implementation for shell completions.
