From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_jit.pkgs.postgis: fix build on darwin
Date: Sat, 21 Sep 2024 09:52:54 +0000
Message-ID: <342369.c2365126337@nixpkgs.nixlore.dev>
In-Reply-To: <342369@nixpkgs.nixlore.dev>
References: <342369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342369#issuecomment-2365126337
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Were you able to build this time or are you still getting that error?

Given that we've built it successfully on at least one machine each, I think it's OK to merge. I'd argue it's a Nix bug then. My money is on some kind of problem with the daemon protocol, wouldn't be the first time in my experience.
