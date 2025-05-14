From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Wed, 14 May 2025 17:29:24 +0000
Message-ID: <402167.c2881008061@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#issuecomment-2881008061
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mold` is just a linker. They seem to use it upstream, but that isn't really a reason to diverge from the `stdenv` here to me. It should be possible to build this without `mold`. I'll have a look at it.

Only mention I see of `mold` is in the `:linker` REPL command: https://github.com/evcxr/evcxr/blob/main/COMMON.md?plain=1#L271
