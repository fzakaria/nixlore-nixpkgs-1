From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.6.0.1 -> 1.7.1
Date: Sun, 17 Mar 2024 17:32:46 +0000
Message-ID: <292320.c2002548500@nixpkgs.nixlore.dev>
In-Reply-To: <292320@nixpkgs.nixlore.dev>
References: <292320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292320#issuecomment-2002548500
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update doesn't seem to work for me. When running e.g.
```
distrobox create -i ubuntu:latest --name ubuntu
distrobox enter ubuntu
```
After container setup I get the error:
```
Error: can only create exec sessions on running containers: container state improper
```
and can't enter the container.
