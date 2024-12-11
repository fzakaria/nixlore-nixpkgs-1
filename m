From: "acmelabrat" <acmelabrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox breaks with kernel 6.12
Date: Wed, 11 Dec 2024 17:25:55 +0000
Message-ID: <363887.c2536621565@nixpkgs.nixlore.dev>
In-Reply-To: <363887@nixpkgs.nixlore.dev>
References: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887#issuecomment-2536621565
X-GitHub-Login: acmelabrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I imagne that's just good luck in terms of the module not getting loaded, since again, this incompatibility is far older than 24.05.

Tested this on Debian and it works with KVM module enabled. The error is reproducible if I actually start VMs simultaneously with KVM and VirtualBox, but that is beside the point; I was just curious.

Just for the record: I can start KVM and VirtualBox VMs in succession just fine on Debian too (which implies both modules being enabled).
