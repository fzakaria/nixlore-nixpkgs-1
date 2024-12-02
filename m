From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Mon, 02 Dec 2024 22:07:57 +0000
Message-ID: <352277.c2513043615@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2513043615
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that its benefits largely overpass its drawbacks/limitations.

I think the opposite ^^ it's a lot of code > 1k including the `nvimSkipModule` for little gain.
This deals with symptoms instead of the root cause and is a burden we take on ourselves without equivalent in the neovim ecosystem.
NB: f an optional module becomes non-optional, we are screwed. 

My philosophy is that people doing the work should have the final word and through nixvim you folks maintain the (neo)vim plugin set so if you are excited about it, go for it.  
I hope it doesn't stop you from adding real sets because I see many new plugin additions without tests (even when plugins have some) and then we pinged on the tracker and it scales badly,
