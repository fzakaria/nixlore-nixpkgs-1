From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12.compiler-rt: fix symlink conflict on darwin
Date: Wed, 27 Nov 2024 15:08:28 +0000
Message-ID: <320106.c2504115855@nixpkgs.nixlore.dev>
In-Reply-To: <320106@nixpkgs.nixlore.dev>
References: <320106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320106#issuecomment-2504115855
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should already be fixed on staging and staging-24.11 branches.

https://github.com/NixOS/nixpkgs/pull/356814
https://github.com/NixOS/nixpkgs/pull/348568

https://hydra.nixos.org/build/279687043
https://hydra.nixos.org/build/279590184
