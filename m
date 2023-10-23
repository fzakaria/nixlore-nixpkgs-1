From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hsa-amd-aqlprofile-bin: 5.7.0 -> 5.7.1
Date: Mon, 23 Oct 2023 20:54:11 +0000
Message-ID: <262750.c1776004187@nixpkgs.nixlore.dev>
In-Reply-To: <262750@nixpkgs.nixlore.dev>
References: <262750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262750#issuecomment-1776004187
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the update script via `nix-update -u ...`, and it works. The ELF binaries in `results/rocmPackages.hsa-amd-aqlprofile-bin/lib/` however are not marked executable.
