From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: Fix 'disallowedRequisites' error
Date: Fri, 26 Jul 2024 20:52:29 +0000
Message-ID: <330026.c2253491205@nixpkgs.nixlore.dev>
In-Reply-To: <330026@nixpkgs.nixlore.dev>
References: <330026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330026#issuecomment-2253491205
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC: @tie you added these bits originally can you look at this?

👀

I'll try to take a look at this tomorrow.

We should probably keep removeReferences though since IIRC neovim embeds the path to the compiler used to build it (e.g. you can verify this with `nix-tree`).
