From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverdm: init at 0.20
Date: Tue, 20 Feb 2024 03:58:21 +0000
Message-ID: <289757.c1953450202@nixpkgs.nixlore.dev>
In-Reply-To: <289757@nixpkgs.nixlore.dev>
References: <289757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289757#issuecomment-1953450202
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[edit] i pushed the updated patch and made some other changes, mostly incorporated the patches from debian.

patch needs to add stat64 for [aarch64-darwin](https://logs.ofborg.org/?key=nixos/nixpkgs.289757&attempt_id=6f2c1dc2-19f2-4751-baa3-a989ba4297d4). attached an update.
[0001-darwin-build-fixes.patch.gz](https://github.com/NixOS/nixpkgs/files/14339189/0001-darwin-build-fixes.patch.gz)
