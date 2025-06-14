From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-05-30
Date: Sat, 14 Jun 2025 06:36:48 +0000
Message-ID: <412425.c2972341963@nixpkgs.nixlore.dev>
In-Reply-To: <412425@nixpkgs.nixlore.dev>
References: <412425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412425#issuecomment-2972341963
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nodejs*`: at a glance, we have lots of build regressions in there, spread across versions and platforms:
https://hydra.nixos.org/eval/1816049?compare=trunk&filter=nodejs
Some of that might be flakiness, but even that's a bit annoying when happening so often, honestly.  @aduh95 might be interested in this.
