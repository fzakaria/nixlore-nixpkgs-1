From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdevil: fix compilation on Darwin with clang
Date: Mon, 06 May 2024 18:10:02 +0000
Message-ID: <309606.c2096625822@nixpkgs.nixlore.dev>
In-Reply-To: <309606@nixpkgs.nixlore.dev>
References: <309606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309606#issuecomment-2096625822
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This can actually be reproduced on Linux too by using `llvmPackages.stdenv`.~~

It's a different warning.
