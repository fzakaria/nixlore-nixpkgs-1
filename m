From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: export minimum bash version for Nix
Date: Wed, 03 Apr 2024 06:59:44 +0000
Message-ID: <299490.c2033704442@nixpkgs.nixlore.dev>
In-Reply-To: <299490@nixpkgs.nixlore.dev>
References: <299490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299490#issuecomment-2033704442
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, the main issue I see with this is how to keep that variable in sync with the check that `setup.sh` does itself, otherwise you'd run the risk of a future change silently breaking this feature again if we forget that the value is defined in two places.

Erk, right :/
Let's forget about it then
