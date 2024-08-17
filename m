From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Sat, 17 Aug 2024 14:40:36 +0000
Message-ID: <335342.c2294878577@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2294878577
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux packages that we should investigate first:

- [x] attic-client (fixed in this pull request)
- [x] nix-doc (fixed in this pull request)
- [x] nix-plugins (cc @shlevy, https://github.com/shlevy/nix-plugins/)
- [x] nix-serve (requires fixing perl bindings)
- [x] nix-serve-ng (cc @Gabriella439 @ncfavier, needs an upstream fix)
- [x] nix-simple-deploy (cc @misuzu, the build error looks very similiar to the perl bindings errors, so we will probably fix it in the nix build instead)
- [x] nixStatic - -python3-static is broken: https://hydra.nixos.org/build/269359150
