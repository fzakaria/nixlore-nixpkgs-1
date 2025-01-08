From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splitcode: add update script; 0.30.0 -> 0.31.2
Date: Wed, 08 Jan 2025 08:07:51 +0000
Message-ID: <370167.c2576999349@nixpkgs.nixlore.dev>
In-Reply-To: <370167@nixpkgs.nixlore.dev>
References: <370167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370167#issuecomment-2576999349
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests seem to hang forever on `aarch64-linux`.
Maybe set `doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)` with a comment saying this.
