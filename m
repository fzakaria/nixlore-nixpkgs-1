From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_15.virtualbox
Date: Fri, 30 May 2025 17:48:31 +0000
Message-ID: <412144.c2923024099@nixpkgs.nixlore.dev>
In-Reply-To: <412144@nixpkgs.nixlore.dev>
References: <412144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412144#issuecomment-2923024099
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FriedrichAltheide I understand Linux Kernel 6.15 is not supported by VirtualBox 7.1.8. However, isn't it best to mark the kernel module as broken for Linux Kernel 6.15 and then remove the broken status when the next version is released?

Also, why not keep this issue open until the build failure is resolved (AKA when the next version is released and the corresponding update PR is merged)?
