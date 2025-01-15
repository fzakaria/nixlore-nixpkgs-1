From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_playwright-driver_1.47.0_=E2=86=92_1.48.0?=
Date: Wed, 15 Jan 2025 16:43:16 +0000
Message-ID: <348930.c2593420908@nixpkgs.nixlore.dev>
In-Reply-To: <348930@nixpkgs.nixlore.dev>
References: <348930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348930#issuecomment-2593420908
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yottanami 

> users to benefit from the new version even without headless browser support for now.

I'm a user of the headless browser.
I think we should release 1.48 first and then research how to migrate to 1.49. Either way packages that are failing in https://github.com/NixOS/nixpkgs/pull/349469 are probably failing in your pr as well.
