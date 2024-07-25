From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 25 Jul 2024 23:24:04 +0000
Message-ID: <314440.c2251561721@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2251561721
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpc, you're raising a discoverability concern on NixOS but I will argue that it belongs to Radicle. Using `settings` and its config-mimicking, instead of inventing ad-hoc options like NixOS used to do before the `settings` framework existed, is what enables NixOS to let the burden of discoverability/maintainability onto Radicle's documentation/code where it's best addressed. Yet, in NixOS, we can address the common need you raised to set pinned repositories by setting an `example` for `settings`.
See https://github.com/NixOS/nixpkgs/pull/330021/files#diff-47ed1acddaad94538b9ee7995ffa8d7cc1376f9667350acee9cec912cec6a3bfR183
