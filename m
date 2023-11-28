From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: fixes #258793
Date: Tue, 28 Nov 2023 15:15:09 +0000
Message-ID: <267319.c1830050465@nixpkgs.nixlore.dev>
In-Reply-To: <267319@nixpkgs.nixlore.dev>
References: <267319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267319#issuecomment-1830050465
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this PR will change much, as having to use `lib.mkForce` is fine. The thing that have been bothering me, is the massive amounts of systemd parameters that have been added to the service, in an attempt to satisfy the systemd security analysis (among other things). If anything should be changed, all the hardening parameters should be behind a option, which could be enabled by default.

Which as far as I know, is a issue that should be dealt with somewhere else, and more broadly for nixpkgs itself. :)
