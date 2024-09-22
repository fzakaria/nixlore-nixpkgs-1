From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nbqa: add passthru.withTools
Date: Sun, 22 Sep 2024 23:16:18 +0000
Message-ID: <343632.c2367011177@nixpkgs.nixlore.dev>
In-Reply-To: <343632@nixpkgs.nixlore.dev>
References: <343632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343632#issuecomment-2367011177
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `pkgs/tools/misc/blacken-docs/default.nix` should be reformatted before moving it
> 
> No point because git correctly identifies the file as being moved.

If you create a commit which only moves the file then that commit won't pass linting.
