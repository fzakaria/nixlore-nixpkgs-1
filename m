From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove patchelf from stdenv
Date: Fri, 06 Dec 2024 15:25:57 +0000
Message-ID: <362353.c2523491369@nixpkgs.nixlore.dev>
In-Reply-To: <362353@nixpkgs.nixlore.dev>
References: <362353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362353#issuecomment-2523491369
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also potentially rewrite patchelf in a memory-safe language that is easier to work with.

There are also projects which implement logic similar to patchelf's, e.g. I know of https://github.com/lief-project/LIEF (it's able to do the section extension, reshuffling etc. things) - might be worth to try using them.
