From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier (using markdown lists)
Date: Fri, 30 May 2025 19:40:52 +0000
Message-ID: <406256.c2923326811@nixpkgs.nixlore.dev>
In-Reply-To: <406256@nixpkgs.nixlore.dev>
References: <406256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406256#issuecomment-2923326811
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also very much like definition lists, and am sorry to lose them. The back-and-forth on the original PR make me think that we'd end up in a quagmire should we fight to keep them, though.

My quality bar here is the Rust documentation. They don't have definition lists. Here's [a random example](https://doc.rust-lang.org/stable/std/env/fn.join_paths.html). Parameters are documented in prose after the function signature.

If anything, what this is showing is that Nix doesn't have a consistent way to express a function signature, which in a lazy dynamically typed language is not a huge surprise.

So I'm a weak yes to this specific proposal and a strong yes on getting something that can automatically say "LGTM" in the docs.
