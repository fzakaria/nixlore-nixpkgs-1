From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] python312Packages.celery: disable flaky test
Date: Mon, 11 Nov 2024 01:39:37 +0000
Message-ID: <354728.c2467068469@nixpkgs.nixlore.dev>
In-Reply-To: <354728@nixpkgs.nixlore.dev>
References: <354728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354728#issuecomment-2467068469
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to backport all the updates, we just need to backport disabling the broken test (9963eb16ec0f1a23b3df95e56a01c50ee4e7249f).

What's really confusing here though is that this test shouldn't be broken on 24.05; it's only supposed to happen with python 3.12 and the default for 24.05 is python 3.11. What gives?

cc @mweinelt
