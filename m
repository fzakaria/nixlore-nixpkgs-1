From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Wed, 09 Oct 2024 08:53:20 +0000
Message-ID: <336988.c2401732673@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2401732673
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @K900 for doing the merging, everything looks fine, I'll just remove the duplicate release note.
I think the only real difference between the two sets of options were the `ProtectProc` and `Umask`: I run the tests on staging-next and DHCP + resolvconf seems to be still ok.
