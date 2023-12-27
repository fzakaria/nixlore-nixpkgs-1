From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Wed, 27 Dec 2023 23:59:26 +0000
Message-ID: <271067.c1870700552@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-1870700552
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I now added a separate service `systemd-tmpfiles-resetup.service` to encode restarting tmpfiles without `--boot`. Hope this fixes it. 
> 
> >  dbus-broker fails is there a test you can point me to? I can't think of another way of verifying this.

I am running with the updated patch now on my system to test.

I can try to reproduce this in a VM test, I think it should be sufficient to restart the tmpfiles service (the one with `--boot`) and then to reload dbus-broker.
