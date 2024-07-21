From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysolfc: 2.21.0 -> 3.0.0
Date: Sun, 21 Jul 2024 19:53:51 +0000
Message-ID: <323445.c2241755895@nixpkgs.nixlore.dev>
In-Reply-To: <323445@nixpkgs.nixlore.dev>
References: <323445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323445#issuecomment-2241755895
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is broken due to the switch from python311 to python312, where pycotap is broken: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python312Packages.pycotap.x86_64-linux

I changed `python3Packages` to `python311Packages` to try to fix it.
