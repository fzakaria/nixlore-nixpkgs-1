From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: make notmuch optional
Date: Tue, 04 Mar 2025 20:44:17 +0000
Message-ID: <387060.c2698860677@nixpkgs.nixlore.dev>
In-Reply-To: <387060@nixpkgs.nixlore.dev>
References: <387060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387060#issuecomment-2698860677
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

Welcome to the Nix community!

Here's my feedback:

> With notmuch recently failing to build, it makes neomutt failing to build too.

I guess this PR is not going to fix that issue since `withNotMuch` is enabled by default. Right?
