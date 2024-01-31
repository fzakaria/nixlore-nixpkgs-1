From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: new Nvidia beta driver 550.40.07
Date: Wed, 31 Jan 2024 11:33:02 +0000
Message-ID: <285112.c1918926885@nixpkgs.nixlore.dev>
In-Reply-To: <285112@nixpkgs.nixlore.dev>
References: <285112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285112#issuecomment-1918926885
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you updated your flake inputs within this week? The commit bumping the driver version to 550 (which you can see [here](https://github.com/NixOS/nixpkgs/commit/0f71ad2021d8d8daa1c99256213051138488d6ff)) only occurred a week ago. If not, run `nix flake lock --update-input nixpkgs` in your flake directory.

No I haven't. I just tried updating it now and did a nixos-rebuild but I'm getting this error message and the rebuild gets stuck there:

```
building the system configuration...
[0/19 built] waiting for lock on '/nix/store/p43fy082gskx906h0kwpf54k080mkjgb-cuda_12.2.2_535.104.05_linux.run'
```
