From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python311Packages.astropy` build failure on x86_64-linux as of `ebde3065`
Date: Wed, 03 Apr 2024 18:00:02 +0000
Message-ID: <300820.c2035256750@nixpkgs.nixlore.dev>
In-Reply-To: <300820@nixpkgs.nixlore.dev>
References: <300820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300820#issuecomment-2035256750
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking so long to reply, I was busy. https://github.com/NixOS/nixpkgs/pull/301311 is suggesting to simply disable that flakey test.. I haven't tested on my machine if it is flakey here as well, but hydra seems to fail that test.
