From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Thu, 18 Jan 2024 22:17:33 +0000
Message-ID: <270727.c1899308937@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1899308937
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this PR is now ready for a final review push and eventual merging.

Test systemd-sysusers:
@ofborg test systemd-sysusers-mutable systemd-sysusers-immutable

Test etc overlay:
@ofborg test activation-etc-overlay-mutable activation-etc-overlay-immutable

Test perlless profiles:
@ofborg test activation-perlless

Prove that I broke nothing:
@ofborg test switchTest mutableUsers sysinit-reactivation
