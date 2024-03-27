From: "workingjubilee" <workingjubilee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Wed, 27 Mar 2024 23:28:31 +0000
Message-ID: <299606.c2024149402@nixpkgs.nixlore.dev>
In-Reply-To: <299606@nixpkgs.nixlore.dev>
References: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606#issuecomment-2024149402
X-GitHub-Login: workingjubilee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

someone putting novel utilities in their path that have the same name as [an ancient piece of Unix tooling that is sufficiently commonplace as to have a POSIX spec since at least 15 years ago](https://pubs.opengroup.org/onlinepubs/9699919799.2008edition/utilities/strip.html) seems like an invitation for trouble in general, akin to making a tool for closed captioning and naming it `cc`. nonetheless perhaps we should be referencing some env var, much like we, if memory serve, respect `$CC`. I think the only reason we don't already is that there's no equally-hoary common standard for an env var that names "path to the `strip` binary that should be used" afaik, so we'd be making something up.
