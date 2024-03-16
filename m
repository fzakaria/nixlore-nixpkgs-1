From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sat, 16 Mar 2024 21:50:17 +0000
Message-ID: <290979.c2002148648@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-2002148648
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge 👋 I think this has now a good balance: it's possible to disable binary mounting and the container `/usr/local/nvidia` with `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories`.

By default they are enabled so that users that enable `virtualisation.containers.cdi.dynamic.nvidia.enable` have a very complete experience out of the box, while it also allows more experienced users to mount less on containers if they wish.

I was weighing adding a list of mounts exposed to users, but I think it's better to wait for the use case to show up.

Regarding `closureinfo`, do you think I can handle that on this PR, or would you prefer to tackle that on a specific PR?

Thanks :)
