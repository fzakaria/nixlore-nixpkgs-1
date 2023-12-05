From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_5: pin stdenv to GCC 12
Date: Tue, 05 Dec 2023 04:46:06 +0000
Message-ID: <271954.c1840003754@nixpkgs.nixlore.dev>
In-Reply-To: <271954@nixpkgs.nixlore.dev>
References: <271954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271954#issuecomment-1840003754
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I got build failures in `rocm-llvm-libc` but I think the first commit in this PR fixes it:

- https://github.com/NixOS/nixpkgs/pull/272190

The second commit in that PR might not be necessary; checking that right now.
