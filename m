From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zap-chip: apack.json missing
Date: Sun, 19 Jan 2025 23:53:54 +0000
Message-ID: <374582.c2601076905@nixpkgs.nixlore.dev>
In-Reply-To: <374582@nixpkgs.nixlore.dev>
References: <374582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374582#issuecomment-2601076905
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you see if [#375071](https://github.com/NixOS/nixpkgs/pull/375071) solves the issue ? apack.json is installed in $out/lib/node_modules/zap

It doesn't work with `slc` even though it opens the `apack.json` file just fine. I'll have to dive a little deeper..
