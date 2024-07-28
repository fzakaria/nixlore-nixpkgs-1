From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh runs on top of Steam
Date: Sun, 28 Jul 2024 02:15:01 +0000
Message-ID: <278204.c2254315214@nixpkgs.nixlore.dev>
In-Reply-To: <278204@nixpkgs.nixlore.dev>
References: <278204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278204#issuecomment-2254315214
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree.  This is a Phosh packaging issue.

As explained in the original report, Phosh is not exposing a `providedSession` (as the other desktop environments do), and it takes over the entire screen as soon as the flake rebuilds.  Neither of those have anything to do with Jovian.  They are mistakes in the packaging that make Phosh not play well with the rest of the ecosystem.
