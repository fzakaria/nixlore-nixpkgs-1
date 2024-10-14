From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonPackage, mkPythonApplication: handle `passthru` with `stdenv.mkDerivation` instead of `lib.extendDerivation`
Date: Mon, 14 Oct 2024 08:46:31 +0000
Message-ID: <347130.r2365810281@nixpkgs.nixlore.dev>
In-Reply-To: <347130@nixpkgs.nixlore.dev>
References: <347130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347130#pullrequestreview-2365810281
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[The issue](https://github.com/NixOS/nixpkgs/issues/288148) was helpful in understanding why we should avoid using `extendDerivation`. Thanks for addressing this.

Reviewed-by: natsukium <natsukium@users.noreply.github.com>
