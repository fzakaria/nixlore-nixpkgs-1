From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sysctl: Harden default options
Date: Thu, 23 May 2024 21:15:57 +0000
Message-ID: <312056.c2128032640@nixpkgs.nixlore.dev>
In-Reply-To: <312056@nixpkgs.nixlore.dev>
References: <312056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312056#issuecomment-2128032640
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the provided `sysctl` values are also provided in the security module and are opt-in by default: https://github.com/NixOS/nixpkgs/blob/46397778ef1f73414b03ed553a3368f0e7e33c2f/nixos/modules/security/misc.nix#L103-L140
