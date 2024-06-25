From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaxlib: fix bazel hash
Date: Tue, 25 Jun 2024 20:41:05 +0000
Message-ID: <321559.c2189929433@nixpkgs.nixlore.dev>
In-Reply-To: <321559@nixpkgs.nixlore.dev>
References: <321559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321559#issuecomment-2189929433
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT2: omg it's o stupid we only expose `bazel-build` as a string in `src` and not, at the very least, as a derivation/an attrset in passthru

Is it the reason why I struggle finding a way to update and fix the hash mismatch in a custom overlay ?
