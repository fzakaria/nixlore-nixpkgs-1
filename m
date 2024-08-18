From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Sun, 18 Aug 2024 20:05:36 +0000
Message-ID: <334286.rc1721047891@nixpkgs.nixlore.dev>
In-Reply-To: <334286.patch.36459caf6823@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev> <334286.patch.36459caf6823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#discussion_r1721047891
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/old-python-packages/cryptography-vectors.nix b/pkgs/tools/filesystems/ceph/old-python-packages/cryptography-vectors.nix
> @@ -0,0 +1,36 @@
> +# This older version only exists because `ceph` needs it, see `cryptography_for_ceph.nix`.

What is that file?
