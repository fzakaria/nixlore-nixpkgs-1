From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_34-bin: mark as insecure because it's EOL; electron-source.electron_34: remove as it's EOL
Date: Thu, 03 Jul 2025 13:48:49 +0000
Message-ID: <419903.c3032351606@nixpkgs.nixlore.dev>
In-Reply-To: <419903@nixpkgs.nixlore.dev>
References: <419903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419903#issuecomment-3032351606
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, `deltachat-desktop` did bump their electron version recently, but there hasn't been a new release yet. [deltachat/deltachat-desktop@3096a70](https://github.com/deltachat/deltachat-desktop/commit/3096a7041c9959237b2bcbf36f0b1554056d019a)

And I'm having trouble building the newest version. It can't find esbuild for some reason.
