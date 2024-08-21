From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 08:55:26 +0000
Message-ID: <336137.c2301523340@nixpkgs.nixlore.dev>
In-Reply-To: <336137@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#issuecomment-2301523340
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I need to validate each URL update

This should be easy with `nixpkgs-review`:

Result of `nixpkgs-review pr 336137` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- luarocks-packages-updater
- nixpkgs-manual
- vimPluginsUpdater

Which means no Vim plugins were changed/removed/added. I also quickly glanced over the diff on generated.nix after the full plugin update and didn't find any plugins that were moved/removed/added (before I created the PR there were a few bugs with sorting).

> This deprecated.json thing is a total mess. What would cleanup look like?

What do you mean? The file `deprecated.json` or the code for it? If the code, it is in a good state compared to other parts of the code I've seen in this file.
