From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Fri, 07 Mar 2025 21:25:41 +0000
Message-ID: <387642.c2707490848@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#issuecomment-2707490848
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is setting `$out/etc/dovecot/modules` make the program reading `/etc/dovecot/modules`? Could you explain more about this?

This is affected by the `mail_plugin_dir` parameter in the `dovecot.conf` configuration file.
