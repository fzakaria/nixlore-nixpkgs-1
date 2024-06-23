From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Sun, 23 Jun 2024 04:07:58 +0000
Message-ID: <320432.c2184497511@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2184497511
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i guess rustc_driver-a6b5571fae8e1338 needs to be linking with libLLVM ?
