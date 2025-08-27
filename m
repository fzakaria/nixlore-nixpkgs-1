From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: preserve runtime directory
Date: Wed, 27 Aug 2025 17:31:08 +0000
Message-ID: <407068.c3229109463@nixpkgs.nixlore.dev>
In-Reply-To: <407068@nixpkgs.nixlore.dev>
References: <407068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407068#issuecomment-3229109463
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That could work, but we might want to enforce that they're under /run
subdirectories to avoid confusingly different behaviour if they're put
somewhere we can't make a RuntimeDirectory.

We should also maybe assert that multiple instances are not sharing a
RuntimeDirectory.
