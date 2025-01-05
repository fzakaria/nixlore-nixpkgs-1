From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: drop
Date: Sun, 05 Jan 2025 04:11:27 +0000
Message-ID: <370821.rc1903193005@nixpkgs.nixlore.dev>
In-Reply-To: <370821.patch.9330230e4757@nixpkgs.nixlore.dev>
References: <370821@nixpkgs.nixlore.dev> <370821.patch.9330230e4757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370821#discussion_r1903193005
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/anbox.nix b/nixos/tests/anbox.nix

Needs to be removed from `nixos/tests/all-tests.nix`

https://github.com/NixOS/nixpkgs/blob/aab274269bd90ab4ab182292868bc5fb3e2b81e6/nixos/tests/all-tests.nix#L127
