From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Sat, 17 Aug 2024 19:21:42 +0000
Message-ID: <334286.r2244139217@nixpkgs.nixlore.dev>
In-Reply-To: <334286@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#pullrequestreview-2244139217
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me; I think the old `cryptography` version is sufficiently hidden away and we should be able to get rid of it on the next major Ceph release. I’m going to merge to unblock `qemu-full` and if we have further nitpicks about the Python packaging we can always adjust later. Thanks for this!

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
