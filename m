From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace broken udev paths with systemd
Date: Tue, 21 Nov 2023 14:00:24 +0000
Message-ID: <268718.c1820980801@nixpkgs.nixlore.dev>
In-Reply-To: <268718@nixpkgs.nixlore.dev>
References: <268718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268718#issuecomment-1820980801
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can use `systemdMinimal` to minimise the closure size impact. 

Maybe not https://github.com/NixOS/nixpkgs/pull/264163

And that PR suggests:
> We replace systemdMinimal with: systemd, if systemd commands or udevadm is needed (bluez) or when systemd is already in the closure (dbus)

So simply systemd is the choice?
