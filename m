From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Tue, 02 Jul 2024 14:37:28 +0000
Message-ID: <323696.c2203393446@nixpkgs.nixlore.dev>
In-Reply-To: <323696@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#issuecomment-2203393446
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's `withGui`, just an option to decide whether to include gui or not, and is often passed as an argument to build tools. The `withGui` in this package is actually building another package. They have different sourceRoots and different dependencies. Calling it `withGui` is quite misleading.
> 
> Yes, there are more cursed examples, see `catppuccin` (although I do want to remove that stuff for a long time)

Right, got it. Thanks @Aleksanaa for clearing that up! So let's not add to the cursed list then :)

I'm inclined to go with Option 2 and have a separate package declaration in `pkgs/by-name/li/lianad/package.nix`. @plebhash, is this alright with you? You can add me and yourself as maintainers there. Then you can just drop the diff in `all-packages.nix` :)

We can investigate option 3 at some later stage.
