From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add support nftables backend
Date: Wed, 06 Aug 2025 16:27:32 +0000
Message-ID: <424422.c3160820304@nixpkgs.nixlore.dev>
In-Reply-To: <424422@nixpkgs.nixlore.dev>
References: <424422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424422#issuecomment-3160820304
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are rules created automatically in iptables?

I think so. My setup for bisecting was:

- checkout the nixpkgs commit indicated by the bisect and apply some patches needed for libvirt to compile and for the VM to run
- rebuild my configuration
- reboot my PC and launch the VM using virt-manager
- reboot the VM
- check to see if there is a connection

The virbr0 interface was already set-up in virt-manager and was set to launch on boot.
