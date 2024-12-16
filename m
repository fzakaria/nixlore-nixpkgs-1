From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Linux Hardened Kernel Updates 2024-12-14
Date: Mon, 16 Dec 2024 14:15:10 +0000
Message-ID: <365214.c2545742386@nixpkgs.nixlore.dev>
In-Reply-To: <365214@nixpkgs.nixlore.dev>
References: <365214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365214#issuecomment-2545742386
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are not the same `option yes` and `yes` are different in one regard: one will fail if it cannot be set during config.

As to not change the semantics of the common config but hardened being unable to config with `yes` hardened ended up with `option yes.`
