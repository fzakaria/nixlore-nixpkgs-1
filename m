From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice (cross-compilation)
Date: Sun, 22 Jun 2025 22:38:30 +0000
Message-ID: <419090.c2994496090@nixpkgs.nixlore.dev>
In-Reply-To: <419090@nixpkgs.nixlore.dev>
References: <419090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419090#issuecomment-2994496090
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Packages from, say mkDerivation don't need any additional configuration to support cross-compilation

They work if they work, basically by accident. Platforms differ, supporting multiple platforms is hard, but cross-compiling is a whole different beast. It and its quirks are never really accounted for when nix packages are written.
