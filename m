From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-guest-modules-mainline: init
Date: Tue, 01 Jul 2025 22:26:30 +0000
Message-ID: <421602.c3025710484@nixpkgs.nixlore.dev>
In-Reply-To: <421602@nixpkgs.nixlore.dev>
References: <421602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421602#issuecomment-3025710484
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The mainline Virtualbox guest modules are not enabled in the NixOS kernel config for whatever reason.

We try to enable everything that can be built as a module automatically in our configuration, so the reason is probably just something went wrong with its dependencies or something.

Edit: Never mind, sorry, I should have read the entire comment. However I wonder if there’s any real reason to prefer the out‐of‐tree ones these days? Do they differ significantly?
