From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Mon, 28 Jul 2025 15:44:18 +0000
Message-ID: <287923.c3127842891@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-3127842891
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This adds a module and should therefore not be backported IIUC

From [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases):

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations. Here are some examples of changes that are okay to backport:
> 
>     ✔️ New packages, modules and functions
>     ✔️ Security fixes
>     ✔️ Package version updates
>         ✔️ Patch versions with fixes
>         ✔️ Minor versions with new functionality, but no breaking changes

I believe this module should just work on 25.05. But will run the tests to make sure.
