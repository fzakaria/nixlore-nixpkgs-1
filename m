From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWIthPlugin: curl for hplip-3.24.4-plugin.run returns error 403
Date: Fri, 21 Mar 2025 12:32:26 +0000
Message-ID: <391727.c2743235969@nixpkgs.nixlore.dev>
In-Reply-To: <391727@nixpkgs.nixlore.dev>
References: <391727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391727#issuecomment-2743235969
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, once you prefetch the file into the nix store (e.g. by `:b pkgs.fetchurl { …; curlOptsList = […]; }` in a `nix shell` - maybe there's some prefetch script that will do the trick, but this way I was sure the output hash will be same as the one used by the package), the unpatched package builds just fine.
