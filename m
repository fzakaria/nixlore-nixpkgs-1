From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Thu, 19 Sep 2024 20:01:06 +0000
Message-ID: <324155.c2362071485@nixpkgs.nixlore.dev>
In-Reply-To: <324155@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#issuecomment-2362071485
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi,
> 
> in the [nix-ros-overlay](https://github.com/lopsided98/nix-ros-overlay/issues/484) project, we're experiencing the following eval failure:
> 
> ```
> error: opening file '/nix/store/l3amk5lsakpc93him5kry24kax23sn4h-source/pkgs/os-specific/darwin/apple-source-releases/xnu/headers-10.12-arm64.txt': No such file or directory
> ```
> 
> Can somebody here suggests what's wrong?

arm64 doesnt support 10.12
