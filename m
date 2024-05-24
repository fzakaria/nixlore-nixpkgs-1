From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add protontricks submodule
Date: Fri, 24 May 2024 17:31:14 +0000
Message-ID: <309585.c2130053229@nixpkgs.nixlore.dev>
In-Reply-To: <309585@nixpkgs.nixlore.dev>
References: <309585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309585#issuecomment-2130053229
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like your suggestion fails the documentation CI (and not just the CI, my system config errors too), apparently option descriptions can't rely on config/pkgs.

Ah, indeed it makes sense; we don't have access to `config` when defining `options`. You could probably dig it out of `options..package.default` but hard-coding like this is fine.
