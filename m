From: "Magicloud" <Magicloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker_25 cannot be started with ZFS.
Date: Sat, 06 Apr 2024 10:38:24 +0000
Message-ID: <301242.c2041044306@nixpkgs.nixlore.dev>
In-Reply-To: <301242@nixpkgs.nixlore.dev>
References: <301242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301242#issuecomment-2041044306
X-GitHub-Login: Magicloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please try specifying zfs as the storage driver. Seems to be [docker/for-linux#579](https://github.com/docker/for-linux/issues/579)

Ah, I see what you meant. Moving the Nix configuration to Docker conf file was a change I made long time ago and forgot about it.
