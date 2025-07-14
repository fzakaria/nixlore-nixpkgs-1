From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: remove duplicate use of the tempAddresses parameter
Date: Mon, 14 Jul 2025 13:15:39 +0000
Message-ID: <348517.c3069582655@nixpkgs.nixlore.dev>
In-Reply-To: <348517@nixpkgs.nixlore.dev>
References: <348517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348517#issuecomment-3069582655
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't understand what is the purpose of this PR.

Using sysctl.conf is the proper way to set the policy and the udev rules are necessary to work around a kernel bug. We can't rely exclusively on the former, we could use exclutively the latter, but what is the point?
Is this just a cosmetic change?
