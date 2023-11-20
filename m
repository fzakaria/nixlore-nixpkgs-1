From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix build due to openblas update; 1483 -> 1538
Date: Mon, 20 Nov 2023 08:30:35 +0000
Message-ID: <268449.c1818449433@nixpkgs.nixlore.dev>
In-Reply-To: <268449@nixpkgs.nixlore.dev>
References: <268449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268449#issuecomment-1818449433
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH I'm not using the OpenBLAS implementation personally and did not test it in depth. I don't really have an opinion on which one to use here, but would suggest to copy the upstream choice from their nix flake.
