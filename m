From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] text-engine: 0.1.1 -> 0.1.1-unstable-2024-09-16
Date: Sun, 05 Jan 2025 17:35:42 +0000
Message-ID: <369058.c2571698647@nixpkgs.nixlore.dev>
In-Reply-To: <369058@nixpkgs.nixlore.dev>
References: <369058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369058#issuecomment-2571698647
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mjakeman/text-engine/issues/40 has this from gnome-extension-manager's author:

> Unfortunately my plans for a GTK native rich text editor never really panned out, and I don't have the time to maintain this library anymore.
> 
> I have a mostly finished rewrite in Zig that lives in-tree inside my game engine, but due to distribution problems with Zig (e.g. it still doesn't run on Asahi Linux), it's not suitable for Extension Manager which makes that a bit of a dead end.
> 
> Re: Extension Manager, my plan is to inline a simple HTML viewer into it and deprecate this library from the next release

The README states: 
> The library is under heavy development and generally not suitable for use in applications.

It would be better if `text-engine` is deprecated and removed since it's an individual library being used by the package author only. (specifically for the program https://github.com/mjakeman/bluetype which is unmaintained atm). So when #369069 is merged, text-engine should be removed next or at least marked as broken due to the newer compiler.
