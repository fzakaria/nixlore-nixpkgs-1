From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: add writeGo[Bin]
Date: Sat, 04 Jul 2026 16:07:38 +0000
Message-ID: <420707.c4882995211@nixpkgs.nixlore.dev>
In-Reply-To: <420707@nixpkgs.nixlore.dev>
References: <420707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420707#issuecomment-4882995211
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not handle external dependencies.

writers is really meant for quick single-file scripts: tiny glue, a one-off CLI, that sort of thing. The moment you need external modules you're dealing with `go.mod`,  vendoring and a `venderHash`, which is exactly what `buildGoModule` exists for.
