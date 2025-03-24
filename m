From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.latest: 2.25 -> 2.26
Date: Mon, 24 Mar 2025 17:02:25 +0000
Message-ID: <388965.c2748821563@nixpkgs.nixlore.dev>
In-Reply-To: <388965@nixpkgs.nixlore.dev>
References: <388965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388965#issuecomment-2748821563
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.nixVersions.latest` (or any other cross) throws at eval time with `error: attribute should be found` now because of some bug in the 2.26 derivation’s splicing code.
