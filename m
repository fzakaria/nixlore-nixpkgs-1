From: "tstack" <tstack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.11.2 -> 0.12.1
Date: Fri, 03 May 2024 02:54:08 +0000
Message-ID: <304752.c2092044964@nixpkgs.nixlore.dev>
In-Reply-To: <304752@nixpkgs.nixlore.dev>
References: <304752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304752#issuecomment-2092044964
X-GitHub-Login: tstack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Full disclosure: that patch should be taken with a fair amount of salt!

You say that, but it's not too different from what was done in the official nix package for the date library:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/howard-hinnant-date/default.nix

I ended up doing this:

https://github.com/tstack/lnav/blob/40a93ca3d398df80601b3382cd2776cd9f53049a/src/third-party/date/src/tz.cpp#L350-L353

Which is what was done here:

https://github.com/HowardHinnant/date/pull/579/files
