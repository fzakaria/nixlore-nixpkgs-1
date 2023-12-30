From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Sat, 30 Dec 2023 01:26:42 +0000
Message-ID: <274161.c1872417967@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-1872417967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything from nixpkgs that comes to your mind, that would change PATH in a way that it is no longer found by prefix-gnulib-mk?

In the sandbox it is cleared.

> Is there a way in nixpkgs with which `perl` could be substituted for a valid absolute path to the perl executable on the current system (for me on macos `/usr/bin/perl`)?

We should probably replace the shebang on line 1 with a perl shebang to avoid this hackery.
