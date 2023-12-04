From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Known `fetchpatch` and `fetchpatch2` issues
Date: Mon, 04 Dec 2023 00:08:49 +0000
Message-ID: <266556.c1837651068@nixpkgs.nixlore.dev>
In-Reply-To: <266556@nixpkgs.nixlore.dev>
References: <266556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266556#issuecomment-1837651068
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those looking for a workaround, use `fetchurl` with a `https://github.com/.../somehash.diff?full_index=1` url to ensure the hash is stable.

`?full_index` is discussed here: https://github.com/orgs/community/discussions/46034#discussioncomment-4846112

This will not support features like `revert = true;`
