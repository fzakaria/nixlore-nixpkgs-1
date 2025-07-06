From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "nixos/dovecot: improve and harden systemd unit"
Date: Sun, 06 Jul 2025 07:23:44 +0000
Message-ID: <422829.c3041082055@nixpkgs.nixlore.dev>
In-Reply-To: <422829@nixpkgs.nixlore.dev>
References: <422829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422829#issuecomment-3041082055
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a hint:
Renaming the systemd service also broke my config because i had overrides setup for `dovecot2.service`.
We should at least include an assertion or something on the old service name to make it fail for people still using it.
