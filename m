From: "papanito" <papanito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_15.evdi
Date: Sun, 22 Jun 2025 14:48:18 +0000
Message-ID: <418072.c2994256964@nixpkgs.nixlore.dev>
In-Reply-To: <418072@nixpkgs.nixlore.dev>
References: <418072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418072#issuecomment-2994256964
X-GitHub-Login: papanito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe not an issue at all: Until now I could build my system without issues. However, now when I add the following line, the build works again

```nix
extraModulePackages = [ config.boot.kernelPackages.evdi ];
```
