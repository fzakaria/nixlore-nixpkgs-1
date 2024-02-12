From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: use networkd for DHCP/RA
Date: Mon, 12 Feb 2024 12:40:58 +0000
Message-ID: <287270.c1938606500@nixpkgs.nixlore.dev>
In-Reply-To: <287270@nixpkgs.nixlore.dev>
References: <287270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287270#issuecomment-1938606500
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started a fix here https://github.com/NixOS/nixpkgs/pull/288123

unfortunately it’s erroring on resolv config now. I’ll try to get to it later, but I’ve got a busy week.

Please run the incus tests on these modules. It would have caught some of the errors in this PR.

VMs have enp5s0 as their first interface, while containers are eth0
