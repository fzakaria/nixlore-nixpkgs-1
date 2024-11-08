From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: Add Update on Shutdown
Date: Fri, 08 Nov 2024 10:05:45 +0000
Message-ID: <354443.c2464298528@nixpkgs.nixlore.dev>
In-Reply-To: <354443@nixpkgs.nixlore.dev>
References: <354443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354443#issuecomment-2464298528
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR add possibility to upgrade your system when you poweroff or reboot nixos.
Example how that work : 

```
system.autoUpgrade = {
    enable = false;
    onShutdown = true;
  };
```
