From: "justinrubek" <justinrubek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32-bit Source games do not launch properly
Date: Mon, 18 Mar 2024 01:54:40 +0000
Message-ID: <271483.c2002739885@nixpkgs.nixlore.dev>
In-Reply-To: <271483@nixpkgs.nixlore.dev>
References: <271483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271483#issuecomment-2002739885
X-GitHub-Login: justinrubek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chaorace's solution doesn't work for me. There's an issue with the nixos module calling override in the package option's `apply`. I am guessing this is because I install steam through nixos and not home-manager. I tried to look for context how the snippet was used in their configuration but didn't find a public repo with it.

using ` environment.systemPackages = [ pkgs.pkgsi686Linux.gperftools ];` and setting launch options works though.
