From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Wed, 10 Sep 2025 18:28:40 +0000
Message-ID: <410814.c3276072554@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-3276072554
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `bolt-launcher`: GTK2 is an optional dependency if enabling RS3, which is disabled by default.

- `runescape` (aka RS3): As far as I know, it cannot run without GTK2. However, Jagex plans to drop this client in favor of their new Jagex Launcher (which bolt-launcher is a replacement for). Given that Jagex is not supporting their launcher on Linux, it's likely this package will be dropped at that time, and bolt-launcher will lose its RS3 functionality or also be replaced by a new solution to keep OSRS and RS3 functional.
