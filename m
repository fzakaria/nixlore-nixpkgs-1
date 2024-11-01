From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 - Feature Freeze & Release Blockers
Date: Fri, 01 Nov 2024 15:42:30 +0000
Message-ID: <344920.c2452095445@nixpkgs.nixlore.dev>
In-Reply-To: <344920@nixpkgs.nixlore.dev>
References: <344920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344920#issuecomment-2452095445
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding Ada, I've been working on updating all packages released by AdaCore to their 25.0.0 version: #352856. This would get rid of the dependency on Python 3.9, but I don't think that's a priority for 24.11?! Unfortunately that causes quite a few undiagnosed regressions. Consequently, I don't think this is a good fit for 24.11.

What we could do for 24.11, is upgrading the default gnat version to 13 to match gcc: #352894.

Edit: Done.
