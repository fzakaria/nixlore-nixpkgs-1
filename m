From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove `pkgs.stdenv` from `storeContents` to minify docker-container.nix.
Date: Fri, 19 Jan 2024 10:28:23 +0000
Message-ID: <279730.c1900145301@nixpkgs.nixlore.dev>
In-Reply-To: <279730@nixpkgs.nixlore.dev>
References: <279730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279730#issuecomment-1900145301
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should document here how much size actually can be saved to let people see whether or not this is worth a change.

This is worth a change as long as it includes a dependency not needed.
