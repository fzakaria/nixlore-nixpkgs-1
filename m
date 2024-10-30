From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: set mainProgram
Date: Wed, 30 Oct 2024 13:31:37 +0000
Message-ID: <352347.c2447171645@nixpkgs.nixlore.dev>
In-Reply-To: <352347@nixpkgs.nixlore.dev>
References: <352347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352347#issuecomment-2447171645
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont think it's necessary. I find `${lua}/bin/lua` clearer/less magical than `${lib.getExe lua}` for instance (and I dont know of many instances of such). It could make a difference when you use luajit instead of lua but even then we have a symlink lua -> luajit.
I am just waiting for eval before merge
