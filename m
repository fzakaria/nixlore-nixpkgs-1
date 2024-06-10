From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockstream-electrs: init at 0.4.1-unstable-2024-11-25
Date: Mon, 10 Jun 2024 19:02:13 +0000
Message-ID: <318195.c2159094089@nixpkgs.nixlore.dev>
In-Reply-To: <318195@nixpkgs.nixlore.dev>
References: <318195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318195#issuecomment-2159094089
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some of the upstream's dev-dependencies (electrumd, elementsd) fail to compile on anything not- x86_64-linux even when `*_SKIP_DOWNLOAD=1`, so I've disabled tests on all other platforms.
