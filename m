From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Tue, 13 May 2025 03:56:59 +0000
Message-ID: <401807.c2874984778@nixpkgs.nixlore.dev>
In-Reply-To: <401807@nixpkgs.nixlore.dev>
References: <401807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401807#issuecomment-2874984778
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 2.7 we need to bump aotriton to match https://github.com/pytorch/pytorch/commit/67742128b76d4610c1bc3f109b8ae81dc4ecd017 or the build fails due to changes to `attn_fwd_compact_varlen`

Made an attempt but aotriton 0.9.2b is failing with `ld: error: unable to insert .comment after .comment`
