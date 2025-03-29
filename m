From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Sat, 29 Mar 2025 01:53:32 +0000
Message-ID: <394068.c2763006449@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2763006449
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try enabling the [sandbox](https://nix.dev/manual/nix/2.24/command-ref/conf-file.html#conf-sandbox) in nix.conf? It seems the nix-community Hydra instance built this just fine 14h ago: https://hydra.nix-community.org/build/4432689
