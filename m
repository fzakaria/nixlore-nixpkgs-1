From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] python312Packages.netbox-interface-synchronization: init at 4.1.4
Date: Sun, 19 Jan 2025 22:38:57 +0000
Message-ID: <374621.c2601050000@nixpkgs.nixlore.dev>
In-Reply-To: <374621@nixpkgs.nixlore.dev>
References: <374621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374621#issuecomment-2601050000
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds fine for python 3.11 on master. But since this is a new package, a build failure here is not a regression either.
> 
> It complains about a missing `attrs`, which is interesting in light of [#374138 (comment)](https://github.com/NixOS/nixpkgs/pull/374138#issuecomment-2596320874) @felbinger.

Weird, I didn't experience this before. This pr actually adds the required modules: https://github.com/NixOS/nixpkgs/pull/374674/files#diff-f78261f4d26e5d238e2b543b8cfd8f544bc1422d9b82d7939bd97f36364893af
Could someone with rights cherrypick c6fa9074f313f1d1caf486a6ce954a74eec9d80e into this branch?
