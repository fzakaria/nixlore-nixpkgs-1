From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmg: 0.5.5 -> 0.5.7
Date: Sun, 28 Jan 2024 19:57:53 +0000
Message-ID: <284124.c1913705060@nixpkgs.nixlore.dev>
In-Reply-To: <284124@nixpkgs.nixlore.dev>
References: <284124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284124#issuecomment-1913705060
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `/nix/store/zv4gsdpzdkpb3aynj3h9agk8wzzyrzj9-rmg-0.5.6//nix/store/zv4gsdpzdkpb3aynj3h9agk8wzzyrzj9-rmg-0.5.6/lib/RMG//Core`

Incorrect CMake variable concatenation.

https://github.com/Rosalie241/RMG/blob/e943e86447bfaa354de12b8e44a2da68dea0f1fa/Source/RMG-Core/Directories.cpp#L240-L252
https://github.com/Rosalie241/RMG/blob/ed9d9cbc0d8bb5e2c9ce9fb1294b17a3daacc786/Source/RMG-Core/Config.hpp.in#L16-L18

I'll submit a fix upstream.
