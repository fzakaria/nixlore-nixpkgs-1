From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Sun, 19 Nov 2023 11:11:12 +0000
Message-ID: <268097.c1817822520@nixpkgs.nixlore.dev>
In-Reply-To: <268097@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#issuecomment-1817822520
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built the entire `release-small.tested` set at 421e8c9b3d0a295957c18c0808a18f79b45354ab on `x86_64-linux`.  No failures, everything built.

@vcunat I would like to merge this to staging once 23.11 has branched off.
