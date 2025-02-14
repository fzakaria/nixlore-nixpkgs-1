From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 15:54:14 +0000
Message-ID: <380691.c2659693378@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-2659693378
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary from what I can tell

Pros

- Fetches more repo metadata to help with prioritizing support
- Generates json structure instead of nix for easier to manage generated file
- Much prettier console output and UX 
- Isn't broken right now
- Out of tree updater program we have access to quick dev with

Cons

- Can no longer update by plugin name
- Doesn't update tree-sitter-grammars anymore

The only one that really hurts is the tree-sitter update imo
