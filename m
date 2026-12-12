From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: enable structuredAttrs
Date: Sat, 12 Dec 2026 00:13:08 +0000
Message-ID: <600042.c7639702865@nixpkgs.nixlore.dev>
In-Reply-To: <600042@nixpkgs.nixlore.dev>
References: <600042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600042#issuecomment-7639702865
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With strictDeps already on, the bash shebangs of `bin/uxterm` and `bin/koi8rxterm` aren't patched (needs `bashNonInteractive` in `buildInputs`), and configure no longer finds `luit` on PATH (needs `luit` in `nativeBuildInputs` as well).
