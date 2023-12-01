From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Fri, 01 Dec 2023 10:44:43 +0000
Message-ID: <269551.c1835870596@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1835870596
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * As @NobbZ mentioned, any links we do put in the message need to keep working in the fairly long term, so adding a manual section and linking to it _is_ locking ourselves into something if that's not where the information should really live.

Why though? We can update this text at any time and it'll propagate to all non-legacy users within at max. 6 months.

We're talking about the dynamic linker deployed into user systems by NixOS on every activation, not anything permanent.

> * the sub-points under "Write a nix expression ..." should ideally live on the web somewhere and just be linked from this message. However no such resource exists currently, and I feel the best place for it is nix.dev, not the nixpkgs manual.

https://nixos.org/manual/nixpkgs/stable/#part-stdenv and https://nixos.org/manual/nixpkgs/stable/#chap-language-support exist and cover the basics.

Also, I see nothing wrong with linking to nix.dev if it's a useful resource.

> the best solution is to cover it as briefly as possible in the message itself.

If you've already gone through the effort of doing that, why not just add it as section to the manual instead and link it?
