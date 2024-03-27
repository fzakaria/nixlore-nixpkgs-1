From: "workingjubilee" <workingjubilee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Wed, 27 Mar 2024 23:56:28 +0000
Message-ID: <299606.c2024170018@nixpkgs.nixlore.dev>
In-Reply-To: <299606@nixpkgs.nixlore.dev>
References: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606#issuecomment-2024170018
X-GitHub-Login: workingjubilee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie I don't want to digress too far since this is about how to solve this issue, but just to explain, my position isn't "users should know better" and more "in the absence of an explicit alternative, `$PATH` **is** the directive where we should be looking for the `strip` tool"... I am afraid that if we made something up but got it wrong and misjudged what we should be doing, as we have before, we'd have made it virtually impossible for you to debug rather than merely pretty tough.
