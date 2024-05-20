From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsswitch: add support for overriding sudoers entries
Date: Mon, 20 May 2024 16:25:51 +0000
Message-ID: <310818.c2120787491@nixpkgs.nixlore.dev>
In-Reply-To: <310818@nixpkgs.nixlore.dev>
References: <310818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310818#issuecomment-2120787491
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlap with https://github.com/NixOS/nixpkgs/pull/309612 - let's merge yours first and I will rebase mine.

By the way, have you figured out how to use netgroups in sudoers rules with ldap or sssd?  I had to disable nsncd and switch to the legacy nscd to make netgroups work.
