From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable `separateDebugInfo` for all ELF platforms
Date: Sat, 29 Jun 2024 16:05:15 +0000
Message-ID: <323405.c2198246085@nixpkgs.nixlore.dev>
In-Reply-To: <323405@nixpkgs.nixlore.dev>
References: <323405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323405#issuecomment-2198246085
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhelmot it enables moving the dwarf sections into a separate ELF rather than stripping them. I had trouble loading the dwarf with OpenBSD's `gdb`, but it did not mess up the original binary as far as I could tell.
