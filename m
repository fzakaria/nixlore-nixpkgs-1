From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_ham: init
Date: Wed, 12 Mar 2025 22:55:31 +0000
Message-ID: <389291.c2719304002@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291#issuecomment-2719304002
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild switch` against this branch and connecting a winlink gateway over ax25 VHF is working as expected:

```
~ # uname -a
Linux nixos 6.13.6 #1-NixOS SMP PREEMPT_DYNAMIC Fri Mar  7 17:27:16 UTC 2025 x86_64 GNU/Linux
~ # pat connect ax25:///WA6BGS-10
2025/03/12 22:51:46 Connecting to WA6BGS-10 (ax25+linux)...
2025/03/12 22:51:47 Connected to WA6BGS-10 (AX.25)
WA6BGS-10 - Linux RMS Gateway 2.5.1 Feb 16 2024 (DM12mr)

WA6BGS-10 Linux RMS Gateway 2.5.1, El Cajon, CA

INFO: Host Name cms.winlink.org, Port 8772
Connected
[WL2K-5.0-B2FWIHJM$]
;PQ: 91123694
CMS via WA6BGS-10 >
>FC EM 27QO2MWJPZWS 652 464 0
Sending checksum 50
FS Y
Remote accepted 27QO2MWJPZWS
Transmitting [Hello from Winlink] [offset 0]
Hello from Winlink: 100%
FF
>FQ
2025/03/12 22:52:35 Disconnected.
```
