From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.16.7 -> 3.19.0
Date: Sat, 17 Feb 2024 15:20:24 +0000
Message-ID: <289534.c1950234706@nixpkgs.nixlore.dev>
In-Reply-To: <289534@nixpkgs.nixlore.dev>
References: <289534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289534#issuecomment-1950234706
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't build rustdesk on aarch64-linux, skipped it in nixpkgs-review

EDIT: 

Hydra can't build it on master on aarch64-linux either. https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.rustdesk-flutter.aarch64-linux 

So this PR isn't breaking the package.
