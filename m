From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] enable signing of kernel modules with external key
Date: Wed, 02 Jul 2025 16:26:59 +0000
Message-ID: <401493.c3028497171@nixpkgs.nixlore.dev>
In-Reply-To: <401493@nixpkgs.nixlore.dev>
References: <401493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401493#issuecomment-3028497171
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing after discussions in the Secure Boot Matrix Channel.

Some ideas from there:
- also look at IMA
- try to keep the kernel build reproducible by including hashes of modules and not signatures
- Have a look at: https://lore.kernel.org/all/20250120-module-hashes-v2-0-ba1184e27b7f@weissschuh.net/
