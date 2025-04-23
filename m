From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Wed, 23 Apr 2025 15:49:57 +0000
Message-ID: <398156.c2824762910@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#issuecomment-2824762910
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we can’t because it’s compilation done by Emacs itself at runtime that’s the issue. I’ve proposed ~~https://github.com/NixOS/nixpkgs/pull/398156~~ https://github.com/NixOS/nixpkgs/pull/401160 as a temporary fix.
