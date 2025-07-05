From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unicon: 11.7 -> 13.2-unstable-2025-06-02
Date: Sat, 05 Jul 2025 16:25:58 +0000
Message-ID: <415118.c3039297383@nixpkgs.nixlore.dev>
In-Reply-To: <415118@nixpkgs.nixlore.dev>
References: <415118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415118#issuecomment-3039297383
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that the issue happens when building the test binaries in parallel and they get assigned the same pseudo-random name. I'll try disabling parallelBuilding.
