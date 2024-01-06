From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 2.8.4 -> 2.9.1
Date: Sat, 06 Jan 2024 12:57:28 +0000
Message-ID: <278594.r1807440407@nixpkgs.nixlore.dev>
In-Reply-To: <278594@nixpkgs.nixlore.dev>
References: <278594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278594#pullrequestreview-1807440407
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` happy, macos 12 x86_64 & nixos x86_64. `passthru.tests` passes, with and without `useQuicTls` set true. `pkgsi686Linux` variant builds. Builds, aarch64-linux with and without `useQuicTls`.

Reviewed-by: risicle <risicle@users.noreply.github.com>
