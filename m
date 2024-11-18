From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] execline: add `withDocs` flag, `execline-minimal` variant; lib/systems: use `execline-minimal` for emulator
Date: Mon, 18 Nov 2024 10:38:54 +0000
Message-ID: <352682.c2482643746@nixpkgs.nixlore.dev>
In-Reply-To: <352682@nixpkgs.nixlore.dev>
References: <352682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352682#issuecomment-2482643746
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still not sure including the man pages (which are developed as a separate package) by default is even a good idea…

I agree with @alyssais. Release dates are not coordinated, so you either need to wait for the man page release or accept out of date man pages in the output.
