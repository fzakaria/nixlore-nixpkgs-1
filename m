From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox breaks with kernel 6.12
Date: Tue, 10 Dec 2024 22:33:58 +0000
Message-ID: <363887.c2533087315@nixpkgs.nixlore.dev>
In-Reply-To: <363887@nixpkgs.nixlore.dev>
References: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887#issuecomment-2533087315
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also running into this issue after upgrading to 24.11 from 24.05. Changed nothing in the config concerning `kvm` or `virtualbox`.

For now the workaround is effective (Thanks @acmelabrat for that - `modprobe -r kvm_intel ; modprobe -r kvm` works here), but I'm also puzzled as to why/how this worked in the previous kernel but does no longer.
