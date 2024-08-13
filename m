From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Tue, 13 Aug 2024 04:04:35 +0000
Message-ID: <334286.c2285299172@nixpkgs.nixlore.dev>
In-Reply-To: <334286@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#issuecomment-2285299172
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'll have to check in the VM tests for these errors -- they should be absent:

Tests are passing without the `ImportError`s, so this looks good to go.
