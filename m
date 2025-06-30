From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: add support for webp images
Date: Mon, 30 Jun 2025 19:14:41 +0000
Message-ID: <421222.c3020415361@nixpkgs.nixlore.dev>
In-Reply-To: <421222@nixpkgs.nixlore.dev>
References: <421222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421222#issuecomment-3020415361
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a dependency and I don't think it makes sense to treat it as one. Adding this to your system's Qt path should work equally well.

A better solution might be to list this, as well as qt5compat and qtmultimedia on the wiki.
