From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mk-python-derivation: add pythonRelaxDepsHook
Date: Thu, 13 Jun 2024 17:32:16 +0000
Message-ID: <319573.c2166403385@nixpkgs.nixlore.dev>
In-Reply-To: <319573@nixpkgs.nixlore.dev>
References: <319573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319573#issuecomment-2166403385
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also triggers for a string, e.g. "foo bar baz" and an integer like `1`, which seems to map to true? Either way, not problematic.
