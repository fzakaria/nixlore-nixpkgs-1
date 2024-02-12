From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mercury-browser-bin: init at 122.0.2
Date: Mon, 12 Feb 2024 22:30:32 +0000
Message-ID: <261805.c1939717550@nixpkgs.nixlore.dev>
In-Reply-To: <261805@nixpkgs.nixlore.dev>
References: <261805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261805#issuecomment-1939717550
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been trying to get this ready to merge, but for some reason I can't get `122.0.2` working. Whenever I run the binary, it segfaults.
> 
> Here's a paste of an `strace -f` on the binary before segfaulting: https://paste.super.fish/p/2rWfmU.txt
> 
> I'll push some updates, such as renaming the package to include `-bin`, and my `update.sh` script, but I can't really push the `122.0.2` update while it's still broken.
> 
> If someone else could take a look at this, it would be greatly appreciated!

It might be difficult to further debug this without knowing which variant you're testing. It may also be beneficial for you to push your current changes, and change this PR to WIP until it is done.
