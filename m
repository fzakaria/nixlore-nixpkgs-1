From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Nvidia busid check
Date: Wed, 12 Mar 2025 20:11:17 +0000
Message-ID: <388892.r2679751601@nixpkgs.nixlore.dev>
In-Reply-To: <388892@nixpkgs.nixlore.dev>
References: <388892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388892#pullrequestreview-2679751601
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This  specifies  the  bus	 location  of  the graphics card.  For
 	      PCI/AGP cards, the bus-id	string has the form PCI:bus@domain:de-
 	      vice:function (e.g., "PCI:1@0:0:0" might be appropriate  for  an
 	      AGP  card). The "@domain"	part can be left out for PCI domain 0.

From https://man.freebsd.org/cgi/man.cgi?query=xorg.conf&sektion=5&manpath=freebsd-ports#DEVICE_SECTION

Looks like the previously allowed `PCI@0` isn't a valid value, so this PR strictly improves the situation.

Reviewed-by: Kiskae <Kiskae@users.noreply.github.com>
