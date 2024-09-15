From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt-build-tools: fix invalid setup-hook
Date: Sun, 15 Sep 2024 01:23:30 +0000
Message-ID: <341934.c2351272641@nixpkgs.nixlore.dev>
In-Reply-To: <341934@nixpkgs.nixlore.dev>
References: <341934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341934#issuecomment-2351272641
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've actually determined my PR in fact causes the postHook to **no longer function**. It seems that using "postHooks+=` is actually correct, although I cannot understand why that's the case.
