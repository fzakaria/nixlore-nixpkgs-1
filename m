From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendDerivation': init to fix overriding issues caused by lib.extendDerivation
Date: Mon, 19 Oct 2026 09:12:25 +0000
Message-ID: <269785.c6263758163@nixpkgs.nixlore.dev>
In-Reply-To: <269785@nixpkgs.nixlore.dev>
References: <269785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269785#issuecomment-6263758163
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's reserve `lib.extendDerivation` as a `stdenv.mkDerivation` implementation detail and use `meta.problems` elsewhere.
E.g., PR #540720
- #540720
