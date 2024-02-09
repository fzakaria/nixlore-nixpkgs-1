From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: nix-collect-garbage --delete-older-than
Date: Fri, 09 Feb 2024 09:35:07 +0000
Message-ID: <282884.c1935600700@nixpkgs.nixlore.dev>
In-Reply-To: <282884@nixpkgs.nixlore.dev>
References: <282884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282884#issuecomment-1935600700
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@langfingaz the documentation on `nix-env --delete-generations` is valid only for that command. The value of `nix.gc.options` is passed to `nix-collect-garbage`. As that manual page says, `--delete-older-than` corresponds to `nix-env --delete-generations old`, where `old` is a fixed special value.

It may be a bit confusing because you have to wire those different things up in your head while reading. Adding a few links would certainly help. But otherwise documentation and option behavior is correct.
