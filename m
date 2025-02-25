From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 5.0.3 -> 5.0.5
Date: Tue, 25 Feb 2025 23:06:28 +0000
Message-ID: <374806.r2642662145@nixpkgs.nixlore.dev>
In-Reply-To: <374806@nixpkgs.nixlore.dev>
References: <374806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374806#pullrequestreview-2642662145
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` reveals no new failures, macos 12 x86_64, nixos x86_64, aarch64-linux.

Built `capstone` & `python312.pkgs.capstone` `pkgsi686Linux`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform` variants, built `capstone` `pkgsStatic`, `pkgsLLVM` variants, nixos x86_64.

Built `capstone` `pkgsStatic` & `pkgsLLVM` variants, aarch64-linux.

Reviewed-by: risicle <risicle@users.noreply.github.com>
