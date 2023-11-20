From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker has deprectated the `devicemapper` storage driver, service fails to start now on zfs systems
Date: Mon, 20 Nov 2023 01:43:12 +0000
Message-ID: <268552.c1818082516@nixpkgs.nixlore.dev>
In-Reply-To: <268552@nixpkgs.nixlore.dev>
References: <268552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268552#issuecomment-1818082516
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feels like the deprecation of it dates of 2018. The “failure, or forcing to explicitly set it is more recent. 

How is you docker configuration in nixos ?
I think the only workaround here is to use the modules options to explicitly set the storage driver to “devicemapper” on your setup to make the docker daemon able to start or explicitly using the zfs device driver ? (https://docs.docker.com/storage/storagedriver/zfs-driver/#configure-docker-with-the-zfs-storage-driver)
