From: "linnnus" <linnnus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators.toPlist: escape XML syntax in strings & keys
Date: Sat, 16 Nov 2024 16:17:27 +0000
Message-ID: <356502.c2480637115@nixpkgs.nixlore.dev>
In-Reply-To: <356502@nixpkgs.nixlore.dev>
References: <356502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356502#issuecomment-2480637115
X-GitHub-Login: linnnus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch! I hadn't thought about that. An initial glance at [public uses of `generators.toPlist`](https://github.com/search?q=language%3ANix+toPlist&type=code) does show at least [one repo does manual escaping](https://github.com/peel/dotfiles/blob/8b0a0c857b5313b11669349de0f2b4ffdce7e74a/modules/darwin/keyboard.nix#L11-L12), though most don't.

If it were up to me it would just be a breaking change in the next version, but to be honest I'm not used to working on projects this large, so I guess that's up to you!
