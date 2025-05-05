From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: add backport label for automatic browser updates
Date: Mon, 05 May 2025 15:58:11 +0000
Message-ID: <402304.c2851468246@nixpkgs.nixlore.dev>
In-Reply-To: <402304@nixpkgs.nixlore.dev>
References: <402304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402304#issuecomment-2851468246
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This had to be reverted in #404405, because it doesn't work **and** breaks the backport label for CI files that was working before. Details over there.
