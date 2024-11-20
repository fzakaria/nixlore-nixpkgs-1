From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Wed, 20 Nov 2024 10:01:47 +0000
Message-ID: <357523.c2488131787@nixpkgs.nixlore.dev>
In-Reply-To: <357523@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#issuecomment-2488131787
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use : 

```
services.hotResize = {
  enable = true;
  device = "/dev/vda1";
  fsType = "ext4";  # or "xfs" or "btrfs"
  mountPoint = "/";
};
```

After you resize your disk just run `nixos-rebuild switch` to apply without reboot.
