From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.examples: Split glibc powerpc64 back into 2 ABI options
Date: Fri, 20 Jun 2025 14:08:34 +0000
Message-ID: <418443.c2991773938@nixpkgs.nixlore.dev>
In-Reply-To: <418443@nixpkgs.nixlore.dev>
References: <418443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418443#issuecomment-2991773938
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I think full NixOS would require ELFv2, since we use static musl in load‐bearing components like setuid wrappers?
