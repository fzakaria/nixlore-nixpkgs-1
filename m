From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: strip newline from machine-id
Date: Fri, 14 Feb 2025 02:54:55 +0000
Message-ID: <375298.c2658150431@nixpkgs.nixlore.dev>
In-Reply-To: <375298@nixpkgs.nixlore.dev>
References: <375298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375298#issuecomment-2658150431
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jmbaur have you run one of the systemd boot tests? I know the change is trivial but for bootloader script changes I am always extra careful.

I should've done that awhile ago, thanks! Tested locally by building `nixosTests.systemd-boot.basic`, unfortunately getting strange ofborg output.
