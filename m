From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Wed, 08 Oct 2025 15:29:45 +0000
Message-ID: <410741.c3382115660@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3382115660
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my very limited experience reviewing LLM-generated code and helping my friends with debugging Nix expressions within Cursor, I find that current models from OpenAI, Anthropic, etc. are *rather terrible* at writing Nix code, despite the sheer volume of Nix expressions available as training data especially within Nixpkgs.

Like, it's not even that they generate expressions that don't *function*. Many times they will propose changes that make no sense at all or are even syntactically invalid. And those changes sometimes find themselves inside PRs to Nixokgs where we're supposed to review them.

Maybe LLMs are great for writing auxiliary code (e.g. update scripts in Python, fetchers in Rust, etc.) and I think they should still be disclosed properly, but other than that I agree that they are rather rubbish for most tasks within Nixpkgs.
