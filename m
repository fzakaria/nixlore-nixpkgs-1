From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Tue, 28 Nov 2023 20:27:01 +0000
Message-ID: <270727.c1830670092@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1830670092
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test systemd-sysusers:
@ofborg test systemd-sysusers-mutable systemd-sysusers-immutable

Test etc overlay:
@ofborg test activation-etc-overlay-mutable activation-etc-overlay-immutable

Test perlless profiles:
@orborg test activation-perlless

Prove that I broke nothing:
@ofborg test switchTest mutableUsers
