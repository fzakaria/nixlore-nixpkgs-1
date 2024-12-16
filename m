From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: missing lib
Date: Mon, 16 Dec 2024 15:17:26 +0000
Message-ID: <365587.c2545902821@nixpkgs.nixlore.dev>
In-Reply-To: <365587@nixpkgs.nixlore.dev>
References: <365587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365587#issuecomment-2545902821
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian does not explicitly enable pam: https://salsa.debian.org/vmware-packaging-team/pkg-open-vm-tools/-/blob/master/debian/rules?ref_type=heads#L16.

When I run the `configurePhase` I see that pam is picked up: `checking for pam_start in -lpam... yes`
