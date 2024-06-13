From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 11:00:27 +0000
Message-ID: <317258.c2165322444@nixpkgs.nixlore.dev>
In-Reply-To: <317258@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#issuecomment-2165322444
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the cleanest way forward is to make `skia-aseprite` and `laf` into separate top-level packages. Can I do it all in this PR or is it more idiomatic to open separate PRs?

Feel free to do it in this PR, in different commits though.
On commit order, order dependencies first, downstream packages at last.
