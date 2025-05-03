From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: fix darwin build, use openvdb 12; openvdb_11: drop
Date: Sat, 03 May 2025 12:26:35 +0000
Message-ID: <403854.r2813218299@nixpkgs.nixlore.dev>
In-Reply-To: <403854@nixpkgs.nixlore.dev>
References: <403854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403854#pullrequestreview-2813218299
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For testing, rebased on top of https://github.com/NixOS/nixpkgs/pull/403769.

Tested building on x86_64-linux (with CUDA), tested VDB import and render.

Tested building on aarch64-darwin, tested on macOS 15:

- Render default cube with EEVEE: ok
- Render default cube with Cycles CPU: ok
- Render default cube with Cycles GPU: **FAILED** (“failed to compile library: source/kernel/device/metal/compat.h”)
