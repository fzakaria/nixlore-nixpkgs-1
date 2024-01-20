From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lsp-mode: Add option to compile with plist support
Date: Sat, 20 Jan 2024 01:01:28 +0000
Message-ID: <281707.c1901507103@nixpkgs.nixlore.dev>
In-Reply-To: <281707@nixpkgs.nixlore.dev>
References: <281707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281707#issuecomment-1901507103
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this documented somewhere?

Every attribute of `mkDerivation` is passed as an environment variable to the builder.  I think I learn that from [nix pills](https://nixos.org/guides/nix-pills/working-derivation).

> how are options like this documented, usually?

I do not think there is a way to document these `withFoo` options.  I have seen issues discussing standardizing these options.  That being said, there is always surprise every time I read the source code of Nixpkgs.

> if you feel like the implementation it too complex to justify this then feel free to close

Actually, the lack of documentation contributes more to my objection.

Let's leave this PR open and see what others think.
