From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/meta: add wikiPages attribute
Date: Mon, 28 Oct 2024 20:04:10 +0000
Message-ID: <351969.c2442512316@nixpkgs.nixlore.dev>
In-Reply-To: <351969@nixpkgs.nixlore.dev>
References: <351969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351969#issuecomment-2442512316
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I used a NixOS test to evaluate this attribute (i.e. `nix eval --json -f . nixosTests.monado.nodes.machine.meta.wikiPages`), but this is obviously not ideal.

I noticed that the manual modules generate a `config.system.build.manual.optionsJSON` so perhaps we should provide a `config.system.build.manual.wikiPagesJSON` derivation?
