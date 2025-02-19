From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra, ghidra-bin: 11.3 -> 11.3.1
Date: Wed, 19 Feb 2025 23:31:35 +0000
Message-ID: <383479.c2670010258@nixpkgs.nixlore.dev>
In-Reply-To: <383479@nixpkgs.nixlore.dev>
References: <383479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383479#issuecomment-2670010258
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still haven't really figured out what's going on in #370662, so macOS is still broken. Maybe it's worth patching in the workaround even if we don't fully understand what's wrong, but I'm afraid I'll break amd64 macOS, and I don't have an amd64 macOS box, so it's a bit hard for me to test it.
