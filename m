From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocdbgapi
Date: Sat, 05 Jul 2025 04:04:36 +0000
Message-ID: <421822.c3037881823@nixpkgs.nixlore.dev>
In-Reply-To: <421822@nixpkgs.nixlore.dev>
References: <421822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421822#issuecomment-3037881823
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm reading the error right it's failing because DoxyEnumFields isn't defined. Had a look for recent suspicious doxygen related changes ~~and didn't see any.~~

Wondering if it's related to #410678?
