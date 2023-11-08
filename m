From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] nixos/release: drop i686-linux support
Date: Wed, 08 Nov 2023 05:58:52 +0000
Message-ID: <266164.c1801142214@nixpkgs.nixlore.dev>
In-Reply-To: <266164@nixpkgs.nixlore.dev>
References: <266164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266164#issuecomment-1801142214
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: dropping the i686 ISO would need also changes elsewhere &ndash; at least 
- [x] https://github.com/NixOS/nixos-channel-scripts/blob/master/mirror-nixos-branch.pl
  https://github.com/NixOS/nixos-channel-scripts/pull/66

I think it's a good direction to at least reduce the amount of i686 NixOS tests, but I'm not sure how far to go.  We surely want to keep building (and caching) some i686 packages.
