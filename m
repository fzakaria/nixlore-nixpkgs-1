From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: Deprecate and remove (buildPython* { ... }).override
Date: Sat, 11 Jan 2025 16:01:24 +0000
Message-ID: <333670.c2585312537@nixpkgs.nixlore.dev>
In-Reply-To: <333670@nixpkgs.nixlore.dev>
References: <333670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333670#issuecomment-2585312537
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huhh in what way is `overridePythonAttrs` a replacement for `override`? I want to edit the args.

This is not the typical `<pkg>.override` documented in the Nixpkgs manual, but a historical remaining produced by the `lib.makeOverridable` call when placing the `buildPython*` into `python3Packages` in `python-package-base.nix`.
