From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: 1.0.8 -> 1.1
Date: Wed, 11 Sep 2024 06:18:06 +0000
Message-ID: <341111.c2342714688@nixpkgs.nixlore.dev>
In-Reply-To: <341111@nixpkgs.nixlore.dev>
References: <341111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341111#issuecomment-2342714688
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this broke the build on x86_64-darwin and is blocking the `nixpkgs-unstable` channel:
https://hydra.nixos.org/build/272148814
