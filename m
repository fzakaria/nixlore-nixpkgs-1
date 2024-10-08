From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Tue, 08 Oct 2024 18:02:23 +0000
Message-ID: <336988.c2400498435@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2400498435
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, what do we do? Izorkin's PR was first (sorry I missed it), but I think this one has more features (removes root, avoids privsep that doesn't work in hardened profile, adds a resolvconf test) and I had already announced it on discourse.
Should I fix the conflict in staging with another PR?

cc @Izorkin
