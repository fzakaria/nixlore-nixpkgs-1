From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: undo split / re-merge library and server
Date: Sun, 13 Jul 2025 15:55:27 +0000
Message-ID: <365428.c3067126670@nixpkgs.nixlore.dev>
In-Reply-To: <365428@nixpkgs.nixlore.dev>
References: <365428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365428#issuecomment-3067126670
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an example of how to enable the update script for both together when they are merged into the same file:

https://github.com/NixOS/nixpkgs/blob/fd3bd33d9b4aec41a3b3696007fd58c815389395/pkgs/by-name/xe/xed/package.nix#L78-L86

If you set up the update script like this, I'm more than happy to merge the merge.

Edit: Or maybe not, because... this example doesn't even work. It seems to have been merged without testing it. See https://github.com/NixOS/nixpkgs/pull/365428#issuecomment-2585310599 - the `subpackage` option doesn't work in these cases. Sorry for the noise.
