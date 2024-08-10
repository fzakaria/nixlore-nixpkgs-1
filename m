From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: provide debug symbols on darwin
Date: Sat, 10 Aug 2024 14:22:04 +0000
Message-ID: <327136.c2282044566@nixpkgs.nixlore.dev>
In-Reply-To: <327136@nixpkgs.nixlore.dev>
References: <327136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327136#issuecomment-2282044566
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to much help from @eljamm in the above discourse thread, I finally have something that builds and seems to work on linux, with and without sysroot, as well as darwin, and provides the `.dSYM` file for the latter.

Sysroot on darwin gets infinite recursion with and without this patch (issue: https://github.com/NixOS/nixpkgs/issues/330036 I assume is ultimately due to https://github.com/NixOS/nixpkgs/issues/180771).

@Mic92 would you mind taking another look?
