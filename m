From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Jul 2025 14:29:36 +0000
Message-ID: <388463.r2975706748@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#pullrequestreview-2975706748
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just porting my config to this and the RFC42 settings… seems like imapsieve settings have gone significant changes with pretty bad documentation on the new stuff, and what this has right now will definitely not work as-is with 2.4.

https://doc.dovecot.org/2.4.0/core/plugins/imap_sieve.html

I finally got what I had in my config working again, search for “cause” for the imapsieve stuff: https://git.dblsaiko.net/systems/commit/?h=push-pmtkvsqnqlzn
