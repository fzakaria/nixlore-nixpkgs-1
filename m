From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_7: fix Rust support with current rustc
Date: Fri, 26 Jan 2024 21:48:16 +0000
Message-ID: <283893.r1846599979@nixpkgs.nixlore.dev>
In-Reply-To: <283893@nixpkgs.nixlore.dev>
References: <283893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283893#pullrequestreview-1846599979
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

One thing though: the `kernel-rust` test fails to build. I'm wondering if we want to hardcode it to use linux_6_7 instead, also apply the rust 1.75 patch to linux_testing or both + make a test-matrix with 6.7 and testing similar to what we do in kernel-generic (cc maintainer @blitz)
