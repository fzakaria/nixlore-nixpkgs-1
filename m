From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpnote: init at 1.23.9
Date: Wed, 13 Mar 2024 07:52:52 +0000
Message-ID: <294931.c1993755267@nixpkgs.nixlore.dev>
In-Reply-To: <294931@nixpkgs.nixlore.dev>
References: <294931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294931#issuecomment-1993755267
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is different now! That's a good sign.
> 
> ```
>        >   = note: ld: framework not found AppKit
> ```

The solution is here, just add `AppKit` in the dependencies, just like you did for `CoreServices`.

Hint: Look for the keyword `AppKit` in `nixpkgs`.

For help, you can join the [Nix On MacOS](https://matrix.to/#/#macos:nixos.org) Matrix room or request help from @NixOS/darwin-maintainers .
