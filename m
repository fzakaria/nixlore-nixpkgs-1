From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: moonfire-nvr: unable to find UI files by default
Date: Sat, 28 Jun 2025 07:09:40 +0000
Message-ID: <420693.c3015043617@nixpkgs.nixlore.dev>
In-Reply-To: <420693@nixpkgs.nixlore.dev>
References: <420693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420693#issuecomment-3015043617
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the package closer and trying to run it, it seems that the UI files aren't actually being built correctly. `pnpm run build` isn't being run so the static files aren't being generated. Here's my package that actually does work: https://codeberg.org/PopeRigby/config/src/branch/main/packages/moonfire-nvr/default.nix
