From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ldc` and all other Dlang programs: SIGSEGV on macOS 15.4 (fixed upstream; released as beta, but see notes)
Date: Wed, 23 Apr 2025 00:25:51 +0000
Message-ID: <398443.c2822769202@nixpkgs.nixlore.dev>
In-Reply-To: <398443@nixpkgs.nixlore.dev>
References: <398443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398443#issuecomment-2822769202
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the `ldc2` binary itself from the bootstrap archives works for some reason, but most other things fail, including the bootstrap version of the `ldmd2` wrapper - meaning that Nix can't build its own version of LDC (Hydra: [`ldc.x86_64-darwin`](https://hydra.nixos.org/build/294781119), [`ldc.aarch64-darwin`](https://hydra.nixos.org/build/294781120)).
