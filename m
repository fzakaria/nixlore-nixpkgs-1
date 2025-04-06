From: "benbot" <benbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Sun, 06 Apr 2025 22:26:42 +0000
Message-ID: <359680.c2781702240@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2781702240
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if it helps at all, on unstable, it looks like 20.11.1 works, ~but 20.13 doesn't~

~I notice that if i try launching 20.11.1 it fails because it can't find libva (unless i add it to LD_LIBRARY_PATH, in which case it works perfect)~

~but 20.13 does not complain. Maybe something changed with regards to libva on newer alvr versions~
