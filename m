From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: add `environmentFile` option
Date: Thu, 03 Jul 2025 06:03:20 +0000
Message-ID: <415394.c3030963330@nixpkgs.nixlore.dev>
In-Reply-To: <415394@nixpkgs.nixlore.dev>
References: <415394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415394#issuecomment-3030963330
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, I looked carefully through oink's source code and it seems like those two API keys are the only env vars used. It only reads these from either the config or the env var. I need to read up on systemd credentials and would appreciate if you knew of a nixpkgs example I could see to do such a thing even if an explicit nixos module option isn't warranted or possible.

I'd be happy to change the PR to any of the solutions you pointed out, either change it to apiSecretFile, use systemd credentials instead, or simply close it (if an option isn't warranted)
