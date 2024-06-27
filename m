From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 27 Jun 2024 13:53:54 +0000
Message-ID: <320189.c2194749303@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#issuecomment-2194749303
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exact command did you use to test building?
>
> `nix-build -A dmt-core` wouldn't work as-is.

`nix-build -E 'with import <nixpkgs> {}; pkgs.python3Packages.callPackage ./package.nix {}'`
