From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] perlPackages: unbreak packages that no longer seem to be broken
Date: Tue, 13 May 2025 20:35:13 +0000
Message-ID: <406708.c2877878800@nixpkgs.nixlore.dev>
In-Reply-To: <406708@nixpkgs.nixlore.dev>
References: <406708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406708#issuecomment-2877878800
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar, yeah it's lame. I wish `nixpkgs-review` would build all unbroken packages and their dependencies (or at least provide an option for doing so), but alas it does not. I've come close a couple of times to trying to jump into the code to see if I could add that feature, but never took the plunge, mostly cause it seems hard. Maybe I'll let Claude Code take a crack at it one of these days and see if it comes up with anything reasonable.
