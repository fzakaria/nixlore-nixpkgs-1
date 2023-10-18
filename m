From: "spacefault" <spacefault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.9.11 -> 0.9.12
Date: Wed, 18 Oct 2023 02:19:13 +0000
Message-ID: <261747.r1683785632@nixpkgs.nixlore.dev>
In-Reply-To: <261747@nixpkgs.nixlore.dev>
References: <261747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261747#pullrequestreview-1683785632
X-GitHub-Login: spacefault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was successfully able to build and run using this command on NixOS (x86_64-linux):

`nix-build -A qjackctl https://github.com/r-ryantm/nixpkgs/archive/dea0729772f44891abd92c3d5a2f5cb74cd037cd.tar.gz`

Everything seems functional, and this should be good for approval.

Reviewed-by: spacefault <spacefault@users.noreply.github.com>
