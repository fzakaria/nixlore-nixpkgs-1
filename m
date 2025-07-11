From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: disable hardening option "relro" on aarch64
Date: Fri, 11 Jul 2025 21:22:11 +0000
Message-ID: <424233.c3063890225@nixpkgs.nixlore.dev>
In-Reply-To: <424233@nixpkgs.nixlore.dev>
References: <424233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424233#issuecomment-3063890225
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this only impacts aarch64, why not gate it for aarch64 only? Can you provide more context or a reproducer so I can understand why it needs to be disabled?
