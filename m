From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: build the grpc gem with gcc13
Date: Wed, 25 Dec 2024 19:48:24 +0000
Message-ID: <367707.c2561986417@nixpkgs.nixlore.dev>
In-Reply-To: <367707@nixpkgs.nixlore.dev>
References: <367707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367707#issuecomment-2561986417
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, man.  The failure apparently remained on aarch64-linux, so it's still blocking `nixos-unstable`.  EDIT: confirmed also separately on `aarch64.nixos.community` machine.
