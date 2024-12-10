From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox breaks with kernel 6.12
Date: Tue, 10 Dec 2024 18:53:10 +0000
Message-ID: <363887.c2532616009@nixpkgs.nixlore.dev>
In-Reply-To: <363887@nixpkgs.nixlore.dev>
References: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887#issuecomment-2532616009
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the second link is from 14 years ago, as in the problem and solution haven't changed in that long, I doubt a kernel version bump is the cause here. vbox is a type-2 hypervisor, kvm is type-1, afaik they've always been incompatible. So blacklisting the module in your config seems to be the way to go.
