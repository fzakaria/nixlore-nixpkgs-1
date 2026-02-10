From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Tue, 10 Feb 2026 08:22:56 +0000
Message-ID: <267311.c3876085620@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-3876085620
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also the checks are exploding on me for the second day: yesterday it was formatting that I can't get out of `nixfmt 1.2.0` locally and today it's some non-existing changes to the files I didn't touch. Could the latter be related to ` python3Packages` in commit messages?

Hopefully these issues will be fixed by the time we reach to this PR again. Let's focus on #487372 in the meantime (I'm marking this one as a draft :pray:).
