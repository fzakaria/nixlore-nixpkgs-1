From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Tue, 13 May 2025 19:01:24 +0000
Message-ID: <402079.c2877639135@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2877639135
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vkravets Hmmm, I may end up just disable checkPhase to see if that helps or like other people grab nodejs 22 as default.

Side rant: 24.11 is supposed to be stable, IMHO, we should have reverted the update of nodejs that happened in #390465 weeks ago instead of keeping 24.11 broken all this time while waiting for a fix to be tested and land.
