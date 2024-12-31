From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emptyFile: use `builtins.path` instead of `runCommand`
Date: Tue, 31 Dec 2024 14:25:46 +0000
Message-ID: <369679.c2566493887@nixpkgs.nixlore.dev>
In-Reply-To: <369679@nixpkgs.nixlore.dev>
References: <369679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369679#issuecomment-2566493887
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went on a long learning expedition from `builtins.path` too. There's a way to convert paths to derivations with a built-in builder called `fetchurl` that's used by [Zilch](https://puck.moe/git/zilch/tree/) but it's very very much on the boundary between bug and feature.

The `runCommand` is just fine.
