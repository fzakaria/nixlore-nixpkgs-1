From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf-c: unstable-2023-07-08 -> 1.5.0
Date: Fri, 26 Jan 2024 13:49:42 +0000
Message-ID: <283783.c1912098904@nixpkgs.nixlore.dev>
In-Reply-To: <283783@nixpkgs.nixlore.dev>
References: <283783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283783#issuecomment-1912098904
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao https://github.com/NLnetLabs/unbound/blob/352245160058e9419565f922d62ce01634280b9d/dnstap/dnstap.m4#L18-L42

This whole mess can be replaced with a call to `PKG_CHECK_MODULES`
