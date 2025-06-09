From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] basalt-monado: fix build with cuda
Date: Mon, 09 Jun 2025 16:01:10 +0000
Message-ID: <415264.c2956224834@nixpkgs.nixlore.dev>
In-Reply-To: <415264@nixpkgs.nixlore.dev>
References: <415264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415264#issuecomment-2956224834
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build -vL --impure --expr "(import ./. {config.cudaSupport = true; config.allowUnfree = true;}).basalt-monado"` builds on x86_64-linux
