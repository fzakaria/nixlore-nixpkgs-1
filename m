From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLinux: Fix result derivation overriding with `passthru` via `stdenv.mkDerivation` instead of `lib.extendDerivation`
Date: Mon, 26 Feb 2024 22:34:15 +0000
Message-ID: <288154.c1965445111@nixpkgs.nixlore.dev>
In-Reply-To: <288154@nixpkgs.nixlore.dev>
References: <288154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288154#issuecomment-1965445111
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @infinisil for testing and merging!

The fix utilize `finalAttrs.finalPackage` provided by #119942, which makes things much easier than the previous take.
