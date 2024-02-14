From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-control-center: fix tls support in online accounts
Date: Wed, 14 Feb 2024 10:20:56 +0000
Message-ID: <288704.c1943463044@nixpkgs.nixlore.dev>
In-Reply-To: <288704@nixpkgs.nixlore.dev>
References: <288704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288704#issuecomment-1943463044
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be nice to provide some more context in the commit message, I am thinking of something like

```
Without the fix Google login shows `TLS support is not available` when the module is
invoked by the c-c-c executable directly (instead of the `cinnamon-settings` program)
*and* glib-networking is not added to GIO_EXTRA_MODULES in the session for some reason
(e.g. not using cinnamon, `services.gnome.glib-networking.enable` disabled or not effected).
```
