From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Code-Editor Zed
Date: Sat, 04 May 2024 18:37:06 +0000
Message-ID: <284064.c2094342074@nixpkgs.nixlore.dev>
In-Reply-To: <284064@nixpkgs.nixlore.dev>
References: <284064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284064#issuecomment-2094342074
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR is merged, and zed-editor in nixpkgs seems to work well enough on Linux (NixOS) these days.

I had to `ln -s $(which rust-analyzer) ~/.config/zed/languages/rust-analyzer/rust-analyzer-2024-04-29` to get the Rust language support working, I think that's the usual thing where silly upstreams download executables from the internet and expect them to work right. And Zed's error handling for that kinda sucked, it can get stuck in a loop.

There's some obvious bugs like Zed will crash if you push key combinations that don't exist on macOS, but I've done hours of programming with it already.

I think this issue can be closed, and more specific issues opened for the rest of the work.
