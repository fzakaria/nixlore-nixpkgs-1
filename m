From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: Fix posix_spawn use on Darwin, Hurd, and other platforms
Date: Tue, 05 Dec 2023 08:54:59 +0000
Message-ID: <272047.c1840293438@nixpkgs.nixlore.dev>
In-Reply-To: <272047@nixpkgs.nixlore.dev>
References: <272047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272047#issuecomment-1840293438
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like [none of the maintainers](https://github.com/NixOS/nixpkgs/commits/6ab8c1f6b3144d176af6ca6d0db23eb2674d843f/pkgs/development/interpreters/guile/3.0.nix) actually maintained `guile_3_0`, I'll merge this and create a PR aimed at removing them.
