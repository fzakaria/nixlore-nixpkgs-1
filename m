From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python312Packages.inkex: fix build
Date: Sat, 14 Dec 2024 22:41:02 +0000
Message-ID: <365140.c2543365595@nixpkgs.nixlore.dev>
In-Reply-To: <365140@nixpkgs.nixlore.dev>
References: <365140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365140#issuecomment-2543365595
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to use it with `fetchpatch2` but since the derivation uses the inkscape source this didn't work

You can use `extraPrefix = "share/extensions/"`.
