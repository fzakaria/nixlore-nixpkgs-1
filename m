From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `pkgs.lua` resolve to lua 5.2.4 instead of a more modern version
Date: Fri, 24 Apr 2026 20:29:23 +0000
Message-ID: <323083.c4316141525@nixpkgs.nixlore.dev>
In-Reply-To: <323083@nixpkgs.nixlore.dev>
References: <323083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323083#issuecomment-4316141525
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can keep a `lua` alias in `aliases.nix` (so a casual/external user will get some lua), but make other references explicit.

Then the nixpkgs tooling will at least yell if `lua` is used without being explicit about the version from inside nixpkgs.
