From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 3.5.9 -> 3.6.3
Date: Sun, 22 Dec 2024 14:46:25 +0000
Message-ID: <361802.c2558480163@nixpkgs.nixlore.dev>
In-Reply-To: <361802@nixpkgs.nixlore.dev>
References: <361802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361802#issuecomment-2558480163
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen everything from a month to a year, until a "ready" pr has been merged.

It's your job to keep the pr up to date. In this case this means to keep updating the version in the file itself, pr title and commit message (simply amend your commit). More complex pull requests, especially those with release note changes, need to be rebased with the master branch, to fix merge conflicts, before the occur.

Sometime, someone will check your pr occasionally. He will test if your changes break the build of another package (see nixpkgs-review), if the changes in the software (in this case the new version) work and if the quality of the nix code is acceptable.
