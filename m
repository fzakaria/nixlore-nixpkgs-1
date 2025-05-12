From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Work around broken build with arrow-cpp >= 20
Date: Mon, 12 May 2025 15:33:45 +0000
Message-ID: <406483.c2873047574@nixpkgs.nixlore.dev>
In-Reply-To: <406483@nixpkgs.nixlore.dev>
References: <406483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406483#issuecomment-2873047574
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that f73c0679d112e6026d16cf74524fc33129b7402b (this PR) and 1b11fd87ccd974a00372978439d6742c05c0fe17 (commit before arrow 20.0.0 in e59c1b4f9d7fdd6f01b22f4eca9d504e9eb2998f) both evaluate to `/nix/store/lmh5aw90q0xg412z18g1092j4sgvzqh5-ceph-19.2.2` on `x86_64-linux`, making this a no-op fixing the build.
