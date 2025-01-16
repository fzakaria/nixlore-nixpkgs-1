From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 20:44:37 +0000
Message-ID: <369988.rc1919173936@nixpkgs.nixlore.dev>
In-Reply-To: <369988.r2557251369@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.r2557251369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1919173936
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0005-Inline-missing-definitions-instead-of-using-private-.patch b/pkgs/by-name/ld/ld64/patches/0005-Inline-missing-definitions-instead-of-using-private-.patch
> @@ -0,0 +1,65 @@
> [...]
> + namespace libunwind {
> +
> +@@ -101,7 +109,7 @@ public:
> + 		uintptr_t		getP(pint_t addr);
> + 	static uint64_t		getULEB128(pint_t& addr, pint_t end);
> + 	static int64_t		getSLEB128(pint_t& addr, pint_t end);
> +-
> ++

nit: unnecessary whitespace change that adds an entire hunk to the patch
