From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Mon, 11 Dec 2023 07:52:23 +0000
Message-ID: <271496.c1849495394@nixpkgs.nixlore.dev>
In-Reply-To: <271496@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#issuecomment-1849495394
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compiling from source is too hard?

Not trivial at least. They use [pnpm](https://pnpm.io) to build the UI and there is no regular lockfile that could be used with npm. I'll give it a try and check how some other packages handled this.

Some examples:
- [geph](https://github.com/NixOS/nixpkgs/blob/3de3f7d87956a2dba7506b65e1c6709e3d6cb377/pkgs/applications/networking/geph/default.nix)
- [pot](https://github.com/NixOS/nixpkgs/blob/3de3f7d87956a2dba7506b65e1c6709e3d6cb377/pkgs/applications/misc/pot/default.nix)
- [vesktop](https://github.com/NixOS/nixpkgs/blob/e97b3e4186bcadf0ef1b6be22b8558eab1cdeb5d/pkgs/by-name/ve/vesktop/package.nix)
