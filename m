From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 21:55:28 +0000
Message-ID: <392471.c2749489934@nixpkgs.nixlore.dev>
In-Reply-To: <392471@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#issuecomment-2749489934
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seems to be unnecessary renaming like the `vim2nix` folder or the `markdown-preview.nvim` (the renaming is worse imo). the moving of the hooks or vim-utils.nix.
>
> nixpkgs is used by many people, let's not rename for the sake of renaming. It can break PRs, forks etc. I know it will break mine, the nixpkgs updater.

They just moved folders so they get placed in appropriate locations for what they are. It's not for nothing, I would think. 
 
> I also dont like the negative in `non-generated` path. Some of them can be "generated" via nix-update or not.
> 

Yeah, I agree I don't like the name either... would be open for suggestions from everyone.

> I kinda liked having all overrides in one file, I found it made it easier to contribute because you knew you just had to look in one place. I fear this makes contributing harder but I can understand why you would want coc packages and lua-based packages in their own files. So maybe to help contributors, reference this change in the doc or at the top of the overrides.nix ?

Yeah, that's fair.. but, they weren't really overrides in the same sense as the others in that file. They were just plugin definitions that weren't part of an update script generating them and are built from existing derivations. I can put a note in docs when we solidify naming / locations.
