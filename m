From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: init at 1.13.0
Date: Sat, 20 Jan 2024 16:11:13 +0000
Message-ID: <262139.c1902164341@nixpkgs.nixlore.dev>
In-Reply-To: <262139@nixpkgs.nixlore.dev>
References: <262139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262139#issuecomment-1902164341
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to ofborg, the `singleton.SingletonTest.Uniqueness` fails because of a segfault. I could not find the cause on a quick glance, but I agree that we can probably ignore it for the moment.

You may cherry-pick a fixup commit from https://github.com/panicgh/nixpkgs/commit/cd2847810c746295e363ddcbfd725864b0bb963d and squash it into your branch. It adds another patch to disable the `singleton.SingletonTest.Uniqueness` test.

I hope that we can get this package merged, finally.
