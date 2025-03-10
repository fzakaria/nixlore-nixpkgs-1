From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imv: add patch for libnsgif
Date: Mon, 10 Mar 2025 15:48:05 +0000
Message-ID: <388255.c2711045685@nixpkgs.nixlore.dev>
In-Reply-To: <388255@nixpkgs.nixlore.dev>
References: <388255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388255#issuecomment-2711045685
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the url is not stable

It was my mistake, I switched from `fetchurl` to `fetchpatch` but forgot to update the hash. The URL is stable, it still returns the old hash with `fetchurl`.
