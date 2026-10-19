From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use `lib.extendDerivation'` instead of `lib.extendDerivation` where appropriate
Date: Mon, 19 Oct 2026 09:16:24 +0000
Message-ID: <271213.c6263831139@nixpkgs.nixlore.dev>
In-Reply-To: <271213@nixpkgs.nixlore.dev>
References: <271213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271213#issuecomment-6263831139
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.extendDerivation` is inherently incompatible with overriders. Use `meta.problems` instead.
