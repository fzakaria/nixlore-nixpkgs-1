From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Sat, 01 Feb 2025 00:49:55 +0000
Message-ID: <336988.c2628633192@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2628633192
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but the basic features are configuring addresses, routes and nameservers, which is what is been tested in NixOS. Your use case may not be rare, but I personally never used it, nor anyone else that maintains NixOS networking tests...

I don't think CAP_SYS_ADMIN is acceptable, at least not by default: it's so overloaded that's basically running as root again.
