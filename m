From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Sat, 30 Aug 2025 03:37:12 +0000
Message-ID: <422562.c3238909125@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#issuecomment-3238909125
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds but doesn't work for me on `aarch64-linux`, it starts and shows Bethesda logo but crashes before reaching menu with this error:
> 
> ```
> *** Fatal Error ***
> Address not mapped to object (signal 11)
> Address: 0x7fff08929000
> ```
> 
> The 0.48 version from `master` works correctly.

I don't have ARM machines to test. Is there any way to fix that?
