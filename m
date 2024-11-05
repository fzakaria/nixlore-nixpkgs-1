From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modrinth Freezes at `pnpm build`
Date: Tue, 05 Nov 2024 18:59:17 +0000
Message-ID: <352586.c2457940189@nixpkgs.nixlore.dev>
In-Reply-To: <352586@nixpkgs.nixlore.dev>
References: <352586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352586#issuecomment-2457940189
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't reproduce the issue with `NIXPKGS_ALLOW_UNFREE=1 nom build nixpkgs/2d2a9ddbe3f2c00747398f3dc9b05f7f2ebb0f53#modrinth-app --impure` (commit rev taken from your dotfiles flake update), if you try again it should download it from the binary cache rather than build it locally.
> 
> I have no idea why pnpm/turbo was just doing nothing.

This depends on the build machine, not on the derivation. This is why this fails/builds on some machines, but not on others. As @FliegendeWurst said, the other issue has more info
