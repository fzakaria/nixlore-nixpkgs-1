From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: Fix 'disallowedRequisites' error
Date: Fri, 26 Jul 2024 00:14:13 +0000
Message-ID: <330026.c2251614623@nixpkgs.nixlore.dev>
In-Reply-To: <330026@nixpkgs.nixlore.dev>
References: <330026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330026#issuecomment-2251614623
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like the `disallowedRequisites` came from https://github.com/NixOS/nixpkgs/commit/9305ed35ec7f38c6fed16e9d6d0dcd788f007b4d
But with removing the `disallowedRequisites` and the `postInstall`
it builds fine with `nix-build  --arg config '{ contentAddressedByDefault = true; }' -A neovim-unwrapped`
CC: @tie you added these bits originally can you look at this?
