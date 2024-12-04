From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copy-tarballs: drop perl bindings
Date: Wed, 04 Dec 2024 10:10:51 +0000
Message-ID: <361700.c2516816147@nixpkgs.nixlore.dev>
In-Reply-To: <361700@nixpkgs.nixlore.dev>
References: <361700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361700#issuecomment-2516816147
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nit: is it worth using `--argstr` when you can directly anti-quote the values into the nix expression? (at least I do assume that it's at least as easy in Perl as in Bash)

It's less mental overhead for me to have to think about potential escaping issues, so I find it easier to read this way.
