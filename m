From: "headblockhead" <headblockhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ncps: delete failing secretKeyPath assertion and wait for network-online.target
Date: Tue, 29 Apr 2025 22:15:02 +0000
Message-ID: <396901.c2840359666@nixpkgs.nixlore.dev>
In-Reply-To: <396901@nixpkgs.nixlore.dev>
References: <396901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396901#issuecomment-2840359666
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good spot! This module has a surprising amount of errors.

I'll add your changes to this PR.

I also already have another PR open to fix a different error in this module (#397685), but I'll close that PR and put the changes it made here, making a single PR to fix the whole module at once.
