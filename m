From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.86.0 -> 1.87.0
Date: Wed, 13 Aug 2025 18:09:28 +0000
Message-ID: <407444.c3184977573@nixpkgs.nixlore.dev>
In-Reply-To: <407444@nixpkgs.nixlore.dev>
References: <407444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407444#issuecomment-3184977573
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (When we really need a newer Rust version on stable, e.g. to build browsers, it's added as a new, versioned attribute.)

Do we have a good example or pattern for creating this versioned backport? I've now hit two security important patches that really should be backported, kanidm and fractal, that need a newer rustc. I'd probably suggest 1.88 since that's what the matrix libraries want.
