From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.41 -> 2.41.1
Date: Mon, 21 Jul 2025 13:33:52 +0000
Message-ID: <422015.c3096815117@nixpkgs.nixlore.dev>
In-Reply-To: <422015@nixpkgs.nixlore.dev>
References: <422015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422015#issuecomment-3096815117
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I verified it at the time but apparently did not tick the box. Just checked again by cherry-picking onto master. They have definitely applied https://github.com/util-linux/util-linux/pull/3013 this time.

`/nix/store/srkra3fa9l5wbynng5npxxlx07a7s4s9-util-linux-minimal-2.41.1-bin` and `/nix/store/ljbpcnhyn641x7kr5p86xqs66i2ms9w4-util-linux-2.41.1-bin` on the community builder.
