From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: --frozen -> --offline
Date: Sun, 12 May 2024 22:16:08 +0000
Message-ID: <310632.c2106391846@nixpkgs.nixlore.dev>
In-Reply-To: <310632@nixpkgs.nixlore.dev>
References: <310632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310632#issuecomment-2106391846
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we include/exclude this for lock files vendored in nixpkgs? I.e. `cargoLock.lockFile = ./Cargo.lock`.
