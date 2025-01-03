From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyopengl-accelerate: fix build with numpy 2 and gcc 14
Date: Fri, 03 Jan 2025 08:11:58 +0000
Message-ID: <369043.r2528689694@nixpkgs.nixlore.dev>
In-Reply-To: <369043@nixpkgs.nixlore.dev>
References: <369043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369043#pullrequestreview-2528689694
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This LGTM. There's work upstream to fix the warnings in https://github.com/mcfletch/pyopengl/pull/112 and https://github.com/mcfletch/pyopengl/commit/44a580aa8c02c36625016cf1d7a53b58931151fa, so soon we might be able to remove the error suppressions.

Reviewed-by: tjni <tjni@users.noreply.github.com>
