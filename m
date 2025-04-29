From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: fix use for cross
Date: Tue, 29 Apr 2025 08:28:41 +0000
Message-ID: <398518.c2837926998@nixpkgs.nixlore.dev>
In-Reply-To: <398518@nixpkgs.nixlore.dev>
References: <398518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398518#issuecomment-2837926998
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> override pnpm in which way?

https://github.com/ryand56/wrangler/blob/v4/pkgs/wrangler/package.nix#L16
I'm trying to override here but the overridden version of pnpm won't build.
