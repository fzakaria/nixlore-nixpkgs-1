From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: create gdm-fingerprint pam config
Date: Tue, 23 Jul 2024 06:55:55 +0000
Message-ID: <282322.c2244393250@nixpkgs.nixlore.dev>
In-Reply-To: <282322@nixpkgs.nixlore.dev>
References: <282322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282322#issuecomment-2244393250
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Side-effect, at least on my machine, when I log in with fingerprint the EDITOR env var is wrongly set to nano, as opposed to logging in with password (nvim). This is annoying, not sure what is causing this.

Probably just needed `pam_env.so` as was done in https://github.com/NixOS/nixpkgs/pull/321591
