From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jikken: 0.8.0 -> 0.8.1
Date: Mon, 18 Nov 2024 00:15:35 +0000
Message-ID: <356212.c2481696009@nixpkgs.nixlore.dev>
In-Reply-To: <356212@nixpkgs.nixlore.dev>
References: <356212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356212#issuecomment-2481696009
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh but we are getting build failures on x86_64-darwin like this:
>   cargo:warning=/nix/store/9l0nxr441n8qr0dk5n48m38dz4dswmg5-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/CommonCrypto/CommonRandom.h:35:9: error: unknown type name 'CCCryptorStatus'

Maybe we need to raise the darwin sdk version.
