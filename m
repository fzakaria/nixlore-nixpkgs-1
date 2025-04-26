From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clash-verge: harden systemd service
Date: Sat, 26 Apr 2025 10:27:51 +0000
Message-ID: <401992.c2832020042@nixpkgs.nixlore.dev>
In-Reply-To: <401992@nixpkgs.nixlore.dev>
References: <401992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401992#issuecomment-2832020042
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with this package, but if we're adding hardening, any chance we can run this as non-root?

Maybe, if the service does not strictly require root, but only want specific capabilities.
