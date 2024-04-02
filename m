From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add parseLinuxConfig, linuxManualConfig: refactor readConfig
Date: Tue, 02 Apr 2024 16:36:08 +0000
Message-ID: <299926.c2032537973@nixpkgs.nixlore.dev>
In-Reply-To: <299926@nixpkgs.nixlore.dev>
References: <299926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299926#issuecomment-2032537973
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm not a fan of this.

Here's an alternative idea: How about exposing the [tool to convert a kernel config to a `config.nix`](https://github.com/NixOS/nixpkgs/blob/9ce47d84cddede3ee9330f63f458e60e267f939c/pkgs/os-specific/linux/kernel/manual-config.nix#L11-L19) somewhere under `pkgs.*`, such that users can commit a `config.nix` instead. And from a `config.nix` it's very straightforward to generate a kernel config again.
