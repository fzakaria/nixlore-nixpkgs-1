From: "joshuakb2" <joshuakb2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox breaks with kernel 6.12
Date: Mon, 29 Dec 2025 18:19:36 +0000
Message-ID: <363887.c3697189046@nixpkgs.nixlore.dev>
In-Reply-To: <363887@nixpkgs.nixlore.dev>
References: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887#issuecomment-3697189046
X-GitHub-Login: joshuakb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is fixed for me as of today on `nixos-unstable`. I took `boot.kernelParams = [ "kvm.enable_virt_at_load=0" ];` out of my config and VirtualBox works fine. Just mentioning in case others are dealing with this issue and find this thread.
