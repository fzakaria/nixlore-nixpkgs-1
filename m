From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-scan: install missing icons
Date: Sat, 15 Feb 2025 11:10:50 +0000
Message-ID: <381004.c2660874173@nixpkgs.nixlore.dev>
In-Reply-To: <381004@nixpkgs.nixlore.dev>
References: <381004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381004#issuecomment-2660874173
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I definitely had the same issue and could reproduce this issue before the change at the time when I made the pr, and after my changes all icons started to show...

If I now build the package before my changes, the icons show as well
It seems I may have forcefully fixed something that should have been (or maybe already now is fixed?) somewhere else?

Sorry for the wrong approach to the issue! Yes, please revert then
