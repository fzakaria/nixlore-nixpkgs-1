From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Sun, 09 Feb 2025 15:30:48 +0000
Message-ID: <362132.c2646358069@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2646358069
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Let me know how to proceed here---should I open a PR to (by default) mimic the behavior of Fedora / AlmaLinux?

I can imagine putting this behind a switch, where its default value depends on whether `systemd-resolved` is used or not, as this clearly breaks expected functionality when using it.
