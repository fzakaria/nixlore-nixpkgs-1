From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security/wrappers: Broken wrapper definition breaks login
Date: Mon, 24 Feb 2025 22:39:37 +0000
Message-ID: <384863.c2679828919@nixpkgs.nixlore.dev>
In-Reply-To: <384863@nixpkgs.nixlore.dev>
References: <384863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384863#issuecomment-2679828919
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, `capsh --supports=cap_net_admin` is a thing, so we probably *could* verify that the configuration is correct (or at least that `capsh` knows what the named cap is, even if we don't know if the *kernel* you're about to boot into knows what it is).
