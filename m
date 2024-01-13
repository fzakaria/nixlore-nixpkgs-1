From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitnuro: add libGL
Date: Sat, 13 Jan 2024 21:26:20 +0000
Message-ID: <278514.c1890772895@nixpkgs.nixlore.dev>
In-Reply-To: <278514@nixpkgs.nixlore.dev>
References: <278514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278514#issuecomment-1890772895
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this bump drops support for previously supported platforms like aarch64-linux and darwin. Were those always broken, or can you add download urls and hashes for those platforms as well?

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.gitnuro.aarch64-linux
https://hydra.nixos.org/job/nixpkgs/trunk/gitnuro.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/gitnuro.aarch64-darwin
