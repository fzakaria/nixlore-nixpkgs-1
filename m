From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP on network bridges
Date: Tue, 09 Jun 2026 17:07:56 +0000
Message-ID: <355450.c4662121467@nixpkgs.nixlore.dev>
In-Reply-To: <355450@nixpkgs.nixlore.dev>
References: <355450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355450#issuecomment-4662121467
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before removing the old config i would make it depricated -> warning that warning can be backported to 26.05  ....

then for 26.11 flip the switch by default and asap all errors are ruled out remove the old scripts.

network setup is something you should not lightly break!
