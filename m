From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Sun, 11 Oct 2026 19:52:09 +0000
Message-ID: <356387.c6113054497@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-6113054497
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to very low activity on the affected packages, I am almost inclined to push this through for 26.11.

As Kodi is quite a popular package, I believe this would cause too much breakage for a release. What if we take this out of 26.11 and instead break all packages still using PCRE right after branch off? That way we would have much more time to find solutions for the remaining uses.

Edit: In general I think we need to do *something* during/right after this release. Otherwise I fear we will still be looking at this when we are releasing 27.05.
