From: "MadeInShineA" <MadeInShineA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Wed, 01 Apr 2026 22:31:23 +0000
Message-ID: <309662.c4173346377@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-4173346377
X-GitHub-Login: MadeInShineA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (not read the whole thread so maybe missing something)
> Since https://github.com/zed-industries/zed/pull/17075, running `zed .` in my `nix develop` environment works fine with Rust. I *only* have rust/cargo setup in my `nix develop` environment.
> 
> Before https://github.com/zed-industries/zed/pull/17075 it would fail miserably to find `rust-analyser`. Starting Zed from outside my `nix develop` environment still fails miserably.
> 
> My config:
> ```
> // Zed settings
> //
> // For information on how to configure Zed, see the Zed
> // documentation: https://zed.dev/docs/configuring-zed
> //
> // To see all of Zed's default settings without changing your
> // custom settings, run `zed: open default settings` from the
> // command palette
> {
>   "ui_font_size": 14,
>   "buffer_font_size": 14,
>   "theme": {
>     "mode": "system",
>     "light": "One Light",
>     "dark": "One Dark"
>   }
> }
> ```
> 

Hello, did you solve this ?
