From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 23.08.1 -> 23.11
Date: Wed, 29 Nov 2023 12:45:22 +0000
Message-ID: <270897.c1831829871@nixpkgs.nixlore.dev>
In-Reply-To: <270897@nixpkgs.nixlore.dev>
References: <270897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270897#issuecomment-1831829871
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Developer builds are now always enabled and can be toggled at runtime by starting `lightningd` with the option `--developer`.

This is not how I see it in the official release notes. Quotation from there:

> To enable developer features use ./configure --enable-debugbuild and set the config option --developer instead.

I think we do not want to use the `--enable-debugbuild`, so the `--developer` will not work, then? I am OK with that though.
