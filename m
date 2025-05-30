From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xow_dongle-firmware: install and use extra firmware blob, linuxPackages.xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Fri, 30 May 2025 09:30:33 +0000
Message-ID: <400938.c2921785686@nixpkgs.nixlore.dev>
In-Reply-To: <400938@nixpkgs.nixlore.dev>
References: <400938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400938#issuecomment-2921785686
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it confirmed to work with linux 6.15? I am using cachyos 6.15 and I am getting a build failure.

Should build fine on 6.15, as the nixpkgs-result review above shows it built fine under `linuxPackages_latest.xone (linuxKernel.packages.linux_6_15.xone)`

It might be the cachyos kernel being broken, I remember reading something on the hyprland discord:

![image](https://github.com/user-attachments/assets/171e4e8e-f18a-4766-b31d-c0a57f188c7e)
