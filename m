From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: 0.3.25 -> 0.3.26
Date: Sun, 07 Jan 2024 18:03:23 +0000
Message-ID: <278429.c1880128058@nixpkgs.nixlore.dev>
In-Reply-To: <278429@nixpkgs.nixlore.dev>
References: <278429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278429#issuecomment-1880128058
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite a few scipy tests fail with `_flapack.error: (liwork>=max(1,10*n)||liwork==-1) failed for 10th keyword liwork: dsyevr:liwork=1` (nixos x86_64)
