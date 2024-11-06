From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty
Date: Wed, 06 Nov 2024 10:14:46 +0000
Message-ID: <353489.c2459211620@nixpkgs.nixlore.dev>
In-Reply-To: <353489@nixpkgs.nixlore.dev>
References: <353489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353489#issuecomment-2459211620
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's not acceptable for Nixpkgs. Please either fix the package or mark it as broken on Darwin.

As https://github.com/NixOS/nix/issues/6049 said, there are a lot of packages can not be built with sandbox=true on darwin.
