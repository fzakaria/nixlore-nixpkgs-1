From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quickfix: fix build on darwin
Date: Tue, 20 Aug 2024 02:20:43 +0000
Message-ID: <333268.c2297838742@nixpkgs.nixlore.dev>
In-Reply-To: <333268@nixpkgs.nixlore.dev>
References: <333268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333268#issuecomment-2297838742
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to be failing on `aarch64-linux` (https://github.com/NixOS/nixpkgs/pull/333268/checks?check_run_id=28920449612). If you can fix it, it would be nice. If not, please adjust the `meta.platforms` to avoid building on unsupported platforms.

I don't have a way to compile it on aarch64, and anyway this package is more than 6 years old, I don't think any fix would be trivial. So I just marked it as broken on aarch64.
