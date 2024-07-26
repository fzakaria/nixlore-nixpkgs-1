From: "tko" <tko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: volk
Date: Fri, 26 Jul 2024 17:37:43 +0000
Message-ID: <328717.c2253199010@nixpkgs.nixlore.dev>
In-Reply-To: <328717@nixpkgs.nixlore.dev>
References: <328717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328717#issuecomment-2253199010
X-GitHub-Login: tko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'` successfully
in `nixpkgs/pkgs/development/libraries/volk`
and it gave me `/nix/store/8l19fbchybsnc6nssz49rvpv9i90rlcb-volk-3.0.0`

does that mean anything to you?

(to me it looks like volk3 would work but I may be missing something, like all the dependent builds I'm guessing)
