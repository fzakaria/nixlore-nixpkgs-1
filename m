From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gcal,git-cola}: set meta.mainProgram
Date: Thu, 04 Jul 2024 15:13:05 +0000
Message-ID: <324569.c2209209488@nixpkgs.nixlore.dev>
In-Reply-To: <324569@nixpkgs.nixlore.dev>
References: <324569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324569#issuecomment-2209209488
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` is not really useful for `meta` changes. Generally just doing eval (e.g.: `ofborg-eval`) is sufficient.

It's useful for downloading the branch, I have an alias for that, quite handy. `nixpkgs-review` rebases to `master` automatically for checking for conflicts. And on leaving the `nixpkgs-review` environment the branch is gone.  While git for it would be a more manual process.
