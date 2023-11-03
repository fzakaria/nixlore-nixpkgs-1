From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: fix splicing
Date: Fri, 03 Nov 2023 02:59:28 +0000
Message-ID: <264903.c1791837458@nixpkgs.nixlore.dev>
In-Reply-To: <264903@nixpkgs.nixlore.dev>
References: <264903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264903#issuecomment-1791837458
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the fix.  There was a rebase issue with the path to meson's `emulator-hook.sh` which got moved into `pkgs/by-name`.
