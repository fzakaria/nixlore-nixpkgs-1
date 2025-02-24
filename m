From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] video2x: init at 6.4.0
Date: Mon, 24 Feb 2025 17:48:24 +0000
Message-ID: <384665.c2679220654@nixpkgs.nixlore.dev>
In-Reply-To: <384665@nixpkgs.nixlore.dev>
References: <384665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384665#issuecomment-2679220654
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alper-han could you please elaborate on the "compilation problems" bit? Did you try compiling from source first?

Nix is - fundamentally  - a source-based package manager, so I think we should strive to compile from source if possible, and fallback to pre-compiled binaries if all other methods fail or if the source code is not public.
