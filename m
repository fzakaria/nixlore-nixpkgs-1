From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dhcpcd: fix hostname via DHCP
Date: Thu, 27 Feb 2025 08:15:13 +0000
Message-ID: <385348.c2687208954@nixpkgs.nixlore.dev>
In-Reply-To: <385348@nixpkgs.nixlore.dev>
References: <385348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385348#issuecomment-2687208954
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only other value I can think of is `nixpkgs` -- can that work? (I'm not opposed to `nixos`, but agree it's nice to separate Nixpkgs from NixOS.)

No it cannot work, it has to be set to the value of the default hostname on the operating system. Unfortunately bf5d64a set that to `nixos` on NixOS, whereas it's usually `localhost` on most systems I've seen.
