From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: am2rlauncher: Fails to open up any .zip file
Date: Fri, 19 Apr 2024 06:19:19 +0000
Message-ID: <304963.c2065837462@nixpkgs.nixlore.dev>
In-Reply-To: <304963@nixpkgs.nixlore.dev>
References: <304963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304963#issuecomment-2065837462
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I think I have a fix in place on the same [branch in my fork](https://github.com/peeley/nixpkgs/tree/am2rlauncher-fix-gsettings-error). Try running `nix run github:peeley/nixpkgs/am2rlauncher-fix-gsettings-error#am2rlauncher`, and see if you still get the errors launching the game or launcher itself.
