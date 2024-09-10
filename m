From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: marked
Date: Tue, 10 Sep 2024 18:41:16 +0000
Message-ID: <341064.c2341748903@nixpkgs.nixlore.dev>
In-Reply-To: <341064@nixpkgs.nixlore.dev>
References: <341064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341064#issuecomment-2341748903
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kinda surprised its not in the nix repo , project has over 30k stars on github

Marked isn't as popular as it used to be. Nowadays developers tend to use [mdx](https://mdxjs.com/) with [remark](https://github.com/remarkjs/remark) and [rehype](https://github.com/rehypejs/rehype). Work is also being put towards [compiling MDX with Rust](https://github.com/wooorm/mdxjs-rs), which should be significantly faster than Marked.
