From: "NateWright" <NateWright@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.6.0.1 -> 1.7.1
Date: Wed, 10 Apr 2024 16:45:03 +0000
Message-ID: <292320.c2048025574@nixpkgs.nixlore.dev>
In-Reply-To: <292320@nixpkgs.nixlore.dev>
References: <292320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292320#issuecomment-2048025574
X-GitHub-Login: NateWright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What version of podman are you using?
> 
> podman version 4.9.3
> 
> Is there anything in directory `~/distrobox/home/u22` which might be interfering? I.e. does the same error occur in a new / clean directory?

No there shouldn't be. I tried the command you had above `distrobox create -i ubuntu:latest --name ubuntu` and `distrobox enter ubuntu` and it has the same issue.
