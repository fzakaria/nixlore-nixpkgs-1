From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: svelte-language-server
Date: Mon, 27 May 2024 16:54:22 +0000
Message-ID: <315134.c2133830117@nixpkgs.nixlore.dev>
In-Reply-To: <315134@nixpkgs.nixlore.dev>
References: <315134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315134#issuecomment-2133830117
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be able to build it without issue with
```
nix build nixpkgs#svelte-language-server --rebuild
```
It looks like you're building a personal website with the package; could you try the command above if you have flakes enabled by chance, or the equivalent nix-build command?

It looks like the reason is that the svelteserver binary isn't being marked as an executable, which is weird since it's definitely an executable when I build it.
