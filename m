From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-conduit: 0.7.0 -> 0.8.0
Date: Thu, 13 Jun 2024 13:46:10 +0000
Message-ID: <319362.c2165725194@nixpkgs.nixlore.dev>
In-Reply-To: <319362@nixpkgs.nixlore.dev>
References: <319362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319362#issuecomment-2165725194
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 24.05 is still on 0.6.0. There is one breaking change from 0.6.0 to 0.7.0 that affects the Nix version as well, which is the new requirement of specifying the database backend, but that is already fulfilled by the NixOS module for conduit in 24.05 and I guess the vulnerability merits a backport, assuming 0.6.0 is affected too?
