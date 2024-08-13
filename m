From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: avoid dashes in specialisation names
Date: Tue, 13 Aug 2024 17:57:05 +0000
Message-ID: <334379.c2286812896@nixpkgs.nixlore.dev>
In-Reply-To: <334379@nixpkgs.nixlore.dev>
References: <334379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334379#issuecomment-2286812896
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yea, the only issue with that is that _technically_ it would break on names including `\x2d`, unless we implemented an entire escaper (or find a pre-existing one). That's, of course, a very esoteric use case though.

If dashes are the only problematic character then it's as simple as `\` → `\x5c` then `-` → `\x2d`.
