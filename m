From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] naja: 0-unstable-2025-01-13 -> 0.1.16; libdwarf-lite: drop
Date: Mon, 16 Jun 2025 13:02:29 +0000
Message-ID: <417226.c2976573766@nixpkgs.nixlore.dev>
In-Reply-To: <417226@nixpkgs.nixlore.dev>
References: <417226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417226#issuecomment-2976573766
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build for `x86_64-darwin` only succeeds if the sandbox is disabled, which I thin is the case for non-Linux platforms on Hydra. As for Ofborg, I'm not sure.
