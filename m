From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffutils-3.10 armv6l-linux linux on qemu
Date: Thu, 11 Apr 2024 14:24:54 +0000
Message-ID: <302050.c2049817631@nixpkgs.nixlore.dev>
In-Reply-To: <302050@nixpkgs.nixlore.dev>
References: <302050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302050#issuecomment-2049817631
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we fix the emulators?  I don't see how it's feasible for Nixpkgs to try to support arbitrary process-level emulators that do who knows how good a job of emulating the platform they're pretending to be.
