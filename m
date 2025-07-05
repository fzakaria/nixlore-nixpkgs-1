From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: improve and harden systemd unit
Date: Sat, 05 Jul 2025 17:10:33 +0000
Message-ID: <418722.c3039405748@nixpkgs.nixlore.dev>
In-Reply-To: <418722@nixpkgs.nixlore.dev>
References: <418722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418722#issuecomment-3039405748
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, This just hit our mailserver this morning and it stopped working. I am yet to diagnose why, but login fails when sending mail, and mails are bouncing.

We're running:

* `nixos-mailserver: gitlab:simple-nixos-mailserver/nixos-mailserver/b10c54606bb5293158c37b1fac3909dc3a26449f?narHash=sha256-dTWYv7EPfS5fM%2B61AUGUd7CD/8DGYdVw/KzGY7XgKq0%3D (2025-06-26 14:52:49)`

good..bad: (which includes this PR)

f596e2141c241f5cca21188543cd4dcda32f2c3c .. a2867cc3f8acc944cb19fe0b73c840e9fa1ba589

Anyone else experiencing this?

Edit: also reported on https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/issues/328.
