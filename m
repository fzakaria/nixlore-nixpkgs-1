From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: missing systemd-sysupdated service
Date: Thu, 28 Aug 2025 08:14:24 +0000
Message-ID: <420485.c3232429718@nixpkgs.nixlore.dev>
In-Reply-To: <420485@nixpkgs.nixlore.dev>
References: <420485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420485#issuecomment-3232429718
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@jmbaur](https://github.com/jmbaur) [@tfc](https://github.com/tfc) Wonderful, PR looks good to me, thanks! Can you take a look at the code in my comments and check if there is anything that would make sense to be added in your PR?

I think the sysupdate module works as intended, see https://github.com/nixos/nixpkgs/blob/4e396fc9ebabe6f31ed16400b3c60f3c2e72f48b/nixos/tests/systemd-sysupdate.nix for verification
