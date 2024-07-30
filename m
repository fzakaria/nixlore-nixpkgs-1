From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: add meta.mainProgram
Date: Tue, 30 Jul 2024 19:42:41 +0000
Message-ID: <331134.c2259083095@nixpkgs.nixlore.dev>
In-Reply-To: <331134@nixpkgs.nixlore.dev>
References: <331134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331134#issuecomment-2259083095
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also `udiskie-info` which provides info about devices, which I don't believe can be handled via `udiskie` itself.

Context is https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes:
>   * Packages like `e2fsprogs` that have multiple executables, none of which can be considered the main program, should not set `meta.mainProgram`.
>   * Packages which are not primarily used for a single executable do not need to set `meta.mainProgram`.
