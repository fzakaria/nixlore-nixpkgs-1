From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_beeper_3.110.1_=E2=86=92_4.0.623?=
Date: Thu, 03 Apr 2025 05:46:15 +0000
Message-ID: <389967.c2774556256@nixpkgs.nixlore.dev>
In-Reply-To: <389967@nixpkgs.nixlore.dev>
References: <389967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389967#issuecomment-2774556256
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for sharing and explaining. Yes, I did read that the desktop app was based off of the Texts.com base, that didn't fully register until now. IIRC, the version (`4.0.522`) I originally tried to build on nix actually had a renamed binary (`beepertexts`), which is probably why I just changed the `pname` altogether. Your approach makes more sense.
> 
> Do you know how the updater script is supposed to be used? My guess is it's a shell script that's exposed to the executable when you click "Check for updates" - is that right?

Hi! The update script is ran by a service account daily I believe. It will attempt to check for updates to the package and actually submit a PR for us for that update.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates

I explained it a little bit in another PR so I'll find the link in a moment.

https://github.com/NixOS/nixpkgs/pull/361944

As you noted, the URL for Beeper changed so the updater script never caught the new update. Thanks for realizing that and creating a new PR!
