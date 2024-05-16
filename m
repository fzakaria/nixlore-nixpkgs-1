From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] docker_24: 24.0.5 -> 24.0.9
Date: Thu, 16 May 2024 10:31:43 +0000
Message-ID: <311958.c2114840723@nixpkgs.nixlore.dev>
In-Reply-To: <311958@nixpkgs.nixlore.dev>
References: <311958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311958#issuecomment-2114840723
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the build on x86_64-linux.  Hydra's tried twice, and I can reproduce locally:
https://hydra.nixos.org/build/260012860#tabs-buildsteps
