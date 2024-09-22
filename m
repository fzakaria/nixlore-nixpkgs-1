From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nbqa: add passthru.withTools
Date: Sun, 22 Sep 2024 22:40:28 +0000
Message-ID: <343632.c2366998602@nixpkgs.nixlore.dev>
In-Reply-To: <343632@nixpkgs.nixlore.dev>
References: <343632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343632#issuecomment-2366998602
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @l0b0 What you're saying doesn't make sense. The functional change (introducing `let`) is exactly what requires reformatting.

`pkgs/tools/misc/blacken-docs/default.nix` should be reformatted before moving it. But you're right that `pkgs/by-name/nb/nbqa/package.nix` doesn't need reformatting before the functional change. In that case, the reformatting should be done as part of the functional change commit, so that each commit passes linting.
