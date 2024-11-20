From: "jimmythedog" <jimmythedog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD cannot install its dependencies on startup
Date: Wed, 20 Nov 2024 10:49:10 +0000
Message-ID: <357182.c2488243167@nixpkgs.nixlore.dev>
In-Reply-To: <357182@nixpkgs.nixlore.dev>
References: <357182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357182#issuecomment-2488243167
X-GitHub-Login: jimmythedog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've uninstalled `FreeCAD`, deleted the entire `~/.local/share/FreeCAD` directory, and it now works!

The offending python scripts **does not** exist in the `~/.local/share/FreeCAD` tree, so I'm wondering if there were files left over from a previous version of `FreeCAD`? :thinking:

Anyway, I'm happy now, and I'd just like to apologise for wasting peoples' time

Thanks again to everyone involved

P.S. I won't close this issue as I'm unsure as to what the workflow is
