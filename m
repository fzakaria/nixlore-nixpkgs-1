From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Wed, 11 Dec 2024 09:45:48 +0000
Message-ID: <357523.c2535336005@nixpkgs.nixlore.dev>
In-Reply-To: <357523@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#issuecomment-2535336005
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New Usage : 

```
services.hotResize = {
  enable = true;
  devices = [
    {
      device = "/dev/vda1";
      fsType = "ext4";
      mountPoint = "/";
    }
    {
      device = "/dev/vdb1";
      fsType = "xfs";
      mountPoint = "/data";
    }
  ];
};
```
