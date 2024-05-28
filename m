From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.eio: 1.0 -> 1.1
Date: Tue, 28 May 2024 12:47:16 +0000
Message-ID: <315334.c2135134385@nixpkgs.nixlore.dev>
In-Reply-To: <315334@nixpkgs.nixlore.dev>
References: <315334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315334#issuecomment-2135134385
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess, although the checks aren't being run, because doCheck isn't set.  I looked into this a bit before, but I couldn't figure out what was going on, because alcotest also didn't seem to do anything.
