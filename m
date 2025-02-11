From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libc: use clang by default
Date: Tue, 11 Feb 2025 14:06:42 +0000
Message-ID: <381065.c2650927683@nixpkgs.nixlore.dev>
In-Reply-To: <381065@nixpkgs.nixlore.dev>
References: <381065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381065#issuecomment-2650927683
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we expect the problem this is working around to be solved at some point in the future?

Not sure, it depends on GCC adding `gnu::naked` for aarch64.
