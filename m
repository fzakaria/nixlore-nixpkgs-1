From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indi-full: Indi 3rdparty refactor
Date: Mon, 05 Aug 2024 15:02:00 +0000
Message-ID: <306650.r2219237828@nixpkgs.nixlore.dev>
In-Reply-To: <306650@nixpkgs.nixlore.dev>
References: <306650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306650#pullrequestreview-2219237828
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks like a very good idea overall, thank you! 

Two (hopefully) minor things left:

  * There is a merge conflict to be resolved
  * It fails on aarch64-linux as it tries to compile with Raspberry Pi GPIO support. Ofborg has the error log here https://logs.ofborg.org/?key=nixos/nixpkgs.306650&attempt_id=c546a1ea-0537-4f2e-b08c-f8d3dd622a59 and it looks like `pigpiod_if2.h` is missing. I'm not sure whether this is because the builder is not a RPi or if there is actually a dependency not declared?

I think we should merge this, after these two are resolved :)
