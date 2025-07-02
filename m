From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strictdoc: 0.0.58 -> 0.9.1
Date: Wed, 02 Jul 2025 10:59:07 +0000
Message-ID: <418354.c3027418499@nixpkgs.nixlore.dev>
In-Reply-To: <418354@nixpkgs.nixlore.dev>
References: <418354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418354#issuecomment-3027418499
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be okay shipping it as `lib.licenses.unfree` unconditionally. I don’t think we should implement their claimed licensing because it seems legally incoherent to me, and I’m therefore not certain that we can treat it as Apache 2.0 in any context. If we felt confident about doing that, then we could just mark it as Apache 2.0 in the package itself.
