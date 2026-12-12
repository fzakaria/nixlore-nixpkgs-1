From: "janechicken" <janechicken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineWow64: enable arm64ec and preserve ARM64X headers on aarch64-linux
Date: Sat, 12 Dec 2026 05:19:13 +0000
Message-ID: <601129.c7645256787@nixpkgs.nixlore.dev>
In-Reply-To: <601129@nixpkgs.nixlore.dev>
References: <601129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601129#issuecomment-7645256787
X-GitHub-Login: janechicken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the diff on https://github.com/NixOS/nixpkgs/pull/598316 and it covers the `arm64ec --enable-archs` part, but aarch64-linux still uses GNU stdenv and GNU strip in fixupPhase with no stripExclude, so the bug will still affect aarch64-linux
