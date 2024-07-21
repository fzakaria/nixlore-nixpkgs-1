From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Containers/toolbox seems broken
Date: Sun, 21 Jul 2024 14:33:43 +0000
Message-ID: <324804.c2241631797@nixpkgs.nixlore.dev>
In-Reply-To: <324804@nixpkgs.nixlore.dev>
References: <324804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324804#issuecomment-2241631797
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I haven't found a way to start the container using toolbox but I ran into this issue : https://github.com/containers/podman/issues/14284 (trying to manually run a shell in the container)

The way to get a shell in the container right now for me, is to disable everything related to Virtualbox and remove my user from the `vboxusers` group and use `podman run --rm -it archlinux-toolbox`
