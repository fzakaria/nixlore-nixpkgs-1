From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: 553 -> 554
Date: Thu, 30 Nov 2023 19:52:58 +0000
Message-ID: <271066.c1834450650@nixpkgs.nixlore.dev>
In-Reply-To: <271066@nixpkgs.nixlore.dev>
References: <271066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271066#issuecomment-1834450650
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 271066` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- hydrus
- hydrus.doc

Runs fine, LGTM.

Adding `db` to the store would be the same as adding it to `/usr/.../hydrus` on a FHS distro where only root has write permissions. It is safe to assume the non-writeable fallback is intended for distributions.
