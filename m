From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: nightly 1963 -> 2043, canary 2573 -> 2695
Date: Mon, 06 Nov 2023 22:56:20 +0000
Message-ID: <264157.c1796993980@nixpkgs.nixlore.dev>
In-Reply-To: <264157@nixpkgs.nixlore.dev>
References: <264157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264157#issuecomment-1796993980
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that the SDL backend crash isn't a regression, and it's also a problem upstream: `https://github.com/citra-emu/citra/issues/7113`
