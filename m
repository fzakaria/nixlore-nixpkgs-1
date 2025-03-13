From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.11 -> 0.3.14-3
Date: Thu, 13 Mar 2025 03:40:12 +0000
Message-ID: <386864.c2719760676@nixpkgs.nixlore.dev>
In-Reply-To: <386864@nixpkgs.nixlore.dev>
References: <386864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386864#issuecomment-2719760676
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deftdawg we got scooped again...they're at 0.3.13 now, lol.

Mac (via `nix-prefetch-url "https://installers.lmstudio.ai/darwin/arm64/0.3.13-1/LM-Studio-0.3.13-1-arm64.dmg" | xargs nix hash to-sri --type sha256`):

`sha256-fPrTbu/qN0SxLhX9ACd1/T3HLFxQDJ7czHg7QTATaLs=`

Linux (via `nix-prefetch-url "https://installers.lmstudio.ai/linux/x64/0.3.13-1/LM-Studio-0.3.13-1-x64.AppImage" | xargs nix hash to-sri --type sha256`):

`sha256-OSNxe2KFj9stnM5x11exMlFDiy+gOa31HRyxzwHtwAk=`
