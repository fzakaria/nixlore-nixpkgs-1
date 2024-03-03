From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockutil: 3.0.2 -> 3.1.3 and refactor to build from source
Date: Sun, 03 Mar 2024 19:14:36 +0000
Message-ID: <293032.c1975268737@nixpkgs.nixlore.dev>
In-Reply-To: <293032@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032#issuecomment-1975268737
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh Thank you for this!

> ❓ Is such a refactoring to build a package from source desirable from this project's point of view or less so?

Yes! In general, building from source is always desirable to nixpkgs, building from pre-packaged binaries is the workaround.

Do you have an idea why the build on x86-64 might have failed? Do you have an x86-64 machine to look into that?

On my aarch64 Mac, `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 293032"` ran fine and the basic functionality seems to work as well.
