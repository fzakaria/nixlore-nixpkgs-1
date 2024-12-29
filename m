From: "jzacsh" <jzacsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: breakpad: src/common/module.cc:194:52: error: 'find_if' is not a member of 'std'
Date: Sun, 29 Dec 2024 04:51:11 +0000
Message-ID: <368994.c2564612566@nixpkgs.nixlore.dev>
In-Reply-To: <368994@nixpkgs.nixlore.dev>
References: <368994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368994#issuecomment-2564612566
X-GitHub-Login: jzacsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [edit] or not. it is at the latest tag: https://chromium.googlesource.com/breakpad/breakpad

oy, good catch. Yeah... if I'm understanding that page right then `v2023.06.01` is the  latest tag (which [indeed nixpackage seems to be at too](https://github.com/NixOS/nixpkgs/blob/cf802984d6b41ea45044455724d5835a4f5fcf81/pkgs/by-name/br/breakpad/package.nix#L17)), which I think just means the breakpad team's tagging-process stopped/broke 18 months ago.
