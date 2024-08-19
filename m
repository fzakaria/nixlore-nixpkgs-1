From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quickfix: fix build on darwin
Date: Mon, 19 Aug 2024 09:10:06 +0000
Message-ID: <333268.c2296065349@nixpkgs.nixlore.dev>
In-Reply-To: <333268@nixpkgs.nixlore.dev>
References: <333268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333268#issuecomment-2296065349
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be failing on `aarch64-linux` (https://github.com/NixOS/nixpkgs/pull/333268/checks?check_run_id=28920449612). If you can fix it, it would be nice. If not, please adjust the `meta.platforms` to avoid building on unsupported platforms.
