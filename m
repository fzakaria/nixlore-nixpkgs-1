From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 19:25:34 +0000
Message-ID: <307880.rc1667417361@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667406198@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667406198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667417361
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch b/pkgs/by-name/ld/ld64/0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
> @@ -0,0 +1,311 @@
> [...]
> ++    }
> ++    const struct ccdigest_info* di = ccsha256_di();
> ++
> ++    ccdigest_di_decl(_di, ctx);
> ++    ccdigest_init(di, ctx);
> ++    ccdigest_update(di, ctx, count, bytes);
> ++    ccdigest_final(di, ctx, digest);
> ++}

ah, bummer. i only saw them used in the patch.
