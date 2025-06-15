From: "sunsetkookaburra" <sunsetkookaburra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_`libfprint-2-tod1-broadcom`_5.12.018_?= =?utf-8?q?=E2=86=92_6.1.26?=
Date: Sun, 15 Jun 2025 23:00:58 +0000
Message-ID: <343133.c2974737895@nixpkgs.nixlore.dev>
In-Reply-To: <343133@nixpkgs.nixlore.dev>
References: <343133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343133#issuecomment-2974737895
X-GitHub-Login: sunsetkookaburra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't got to the bug report yet, probably a little too eager after what success I did have.

I figure the best chance of it being taken a look at is if I can reproduce it on Ubuntu for them (and specifically the version my laptop was "Certified" for). Just a little tricky to set aside some time at the moment to try putting it on the laptop again.

With the `jammy` branch, I think it was the first release of the cv3plus driver and attempted to bundle both cv3 and cv3plus drivers together. It got reverted but it took a little while before the cv3plus drivers were 'public' again in their own repository: https://git.launchpad.net/~oem-solutions-engineers/pc-enablement/+git/libfprint-2-tod1-broadcom-cv3plus
