From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsoap: fix cross compilation
Date: Wed, 28 Aug 2024 13:51:44 +0000
Message-ID: <337935.r2266343175@nixpkgs.nixlore.dev>
In-Reply-To: <337935@nixpkgs.nixlore.dev>
References: <337935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337935#pullrequestreview-2266343175
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

According to https://nixos.org/manual/nixpkgs/stable/#chap-cross, I think `!stdenv.buildPlatform.canExecute stdenv.hostPlatform` is the preferred "isCross" check. (But nixpkgs isn't entirely consistent here :smile:) I think it allows not needlessly treating i686 builds on x86_64 platforms as cross compilation.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
