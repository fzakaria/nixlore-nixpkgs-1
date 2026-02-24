From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Tue, 24 Feb 2026 21:10:32 +0000
Message-ID: <379864.rc2849567394@nixpkgs.nixlore.dev>
In-Reply-To: <379864.patch.7247c01979b6@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev> <379864.patch.7247c01979b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#discussion_r2849567394
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docopts/package.nix b/pkgs/by-name/do/docopts/package.nix

`patchShebangs` ...

But I don't think you need to patch `#!/usr/bin/env bash` at all, because it's not callable anymore anyway and because it's debatable if the user actually wants their own bash on call. Doesn't hurt either, though 🤷.
