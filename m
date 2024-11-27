From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fileSystems: add enable option
Date: Wed, 27 Nov 2024 18:08:49 +0000
Message-ID: <301915.c2504520840@nixpkgs.nixlore.dev>
In-Reply-To: <301915@nixpkgs.nixlore.dev>
References: <301915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301915#issuecomment-2504520840
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's any technical blockers.

There's also no workarounds that I'm aware of.

Here's how I patch my nixpkgs with this PR to be able to have NixOS in a nspawn container: https://github.com/PaulGrandperrin/nix-systems/blob/main/nixosModules%2Fshared%2Fnspawns.nix#L182
