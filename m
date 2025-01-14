From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce stub-ld build time closure
Date: Tue, 14 Jan 2025 16:58:31 +0000
Message-ID: <373776.c2590568893@nixpkgs.nixlore.dev>
In-Reply-To: <373776@nixpkgs.nixlore.dev>
References: <373776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373776#issuecomment-2590568893
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old version of nix-ld where using [nolibc](https://github.com/torvalds/linux/tree/master/tools/include/nolibc) before it was switch to the rust code base, if you need inspiration. glibcStatic might produce a bigger binary also not quite sure if it would be truly static after that (i.e. there glibc likes to load nss modules in some cases).
