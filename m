From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sigil: 2.4.2 -> 2.5.0
Date: Fri, 23 May 2025 13:21:11 +0000
Message-ID: <410038.c2904407158@nixpkgs.nixlore.dev>
In-Reply-To: <410038@nixpkgs.nixlore.dev>
References: <410038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410038#issuecomment-2904407158
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is wrong with auto wrapping?

I'm not sure why it didn't show up last time, but $out/bin/sigil is a shell script, not an ELF file, so it will not be wrapped automatically.

Reference: https://nixos.org/manual/nixpkgs/unstable/#qt-runtime-dependencies
