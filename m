From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentofu-ls: 0-unstable-2025-02-26 -> 0.0.2
Date: Tue, 10 Jun 2025 14:38:37 +0000
Message-ID: <415582.r2913874531@nixpkgs.nixlore.dev>
In-Reply-To: <415582@nixpkgs.nixlore.dev>
References: <415582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415582#pullrequestreview-2913874531
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try supplying the `version` to `ldflags`? Like so, we could add `versionCheckHook`. For now, `tofu-ls --version` gives `0.0.1-alpha8`.

Also, maybe we should consider moving this package to `tofu-ls/package.nix`.
