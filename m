From: "marek287" <marek287@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager: Too many open files in system despite high LimitNOFILE
Date: Tue, 01 Jul 2025 19:00:28 +0000
Message-ID: <420006.c3025193006@nixpkgs.nixlore.dev>
In-Reply-To: <420006@nixpkgs.nixlore.dev>
References: <420006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420006#issuecomment-3025193006
X-GitHub-Login: marek287
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hardware.firmware = [ pkgs.b43Firmware_6_30_163_46 ];
boot.kernelModules = [ "b43" ];
boot.blacklistedKernelModules = [ "wl" ];
```
This solves my problem.
