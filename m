From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ups: shutdown UPS at host shutdown
Date: Sat, 28 Sep 2024 19:08:54 +0000
Message-ID: <344940.c2380868255@nixpkgs.nixlore.dev>
In-Reply-To: <344940@nixpkgs.nixlore.dev>
References: <344940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344940#issuecomment-2380868255
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last two pushes:
* Fix typo/grammar in release notes entry.
* Use lib.mkDefault on POWERDOWNFLAG default value, so that users don't need to use lib.mkForce to disable it.
