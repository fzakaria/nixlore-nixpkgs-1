From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Tue, 05 Mar 2024 12:59:28 +0000
Message-ID: <290662.c1978725786@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1978725786
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the results of my tests today:
Using firefox on NixOS host with no pcscd plugins enabled: not working
Using firefox on debian-latest container with no pcscd plugins enabled: not working

Using firefox on NixOS host with only the acsccid pcscd plugin enabled: not working
Using firefox on debian-latest distrobox container with only the acsccid pcscd plugin enabled: working (only in the debian-latest container!)
