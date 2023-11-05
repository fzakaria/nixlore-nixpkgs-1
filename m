From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: correct kernelPatches.extraConfig documentation
Date: Sun, 05 Nov 2023 12:17:55 +0000
Message-ID: <262595.c1793720858@nixpkgs.nixlore.dev>
In-Reply-To: <262595@nixpkgs.nixlore.dev>
References: <262595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262595#issuecomment-1793720858
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you are interested in kernel config, kernelPatches should use extraStructuredSettings instead, it would allow to detect more conflicts/and have fewer rebuilds too.
