From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: undo split / re-merge library and server
Date: Sat, 22 Feb 2025 10:06:40 +0000
Message-ID: <365428.c2676130773@nixpkgs.nixlore.dev>
In-Reply-To: <365428@nixpkgs.nixlore.dev>
References: <365428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365428#issuecomment-2676130773
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, I just found `_experimental-update-script-combinators` in nixpkgs: https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/combinators.nix

Here are some examples how they can be used to update multiple packages at once:
- Split packages: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mo/moralerspace/package.nix
- Merged packages: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mo/mozillavpn/package.nix

Note that for this to work, both packages need an attribute path they are accessible at - so the current approach to merging here will not work.
