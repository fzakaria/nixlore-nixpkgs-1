From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: cannot no longer set `privateTmp = false;`
Date: Wed, 23 Oct 2024 11:57:05 +0000
Message-ID: <350598.c2431887612@nixpkgs.nixlore.dev>
In-Reply-To: <350598@nixpkgs.nixlore.dev>
References: <350598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350598#issuecomment-2431887612
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'll give it a shot. Currently rebuilding my system.


Also FWIW I can run gamescope just fine outside of steam IE

```
env DXVK_HDR=1 gamescope --adaptive-sync --force-grab-cursor --rt -f -W 3840 -H 2160 -r 240 --prefer-vk-device 1002:744c  --hdr-enabled --hdr-debug-force-output -- vkcube
[gamescope] [Info]  console: gamescope version 056b79e5f8a40568bb7e7927ce77868f243a3d3e (gcc 13.3.0)
```
