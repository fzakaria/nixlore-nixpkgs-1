From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xrdp: use --replace-fail with substituteInPlace, try #2
Date: Tue, 01 Jul 2025 10:20:01 +0000
Message-ID: <392512.c3023210049@nixpkgs.nixlore.dev>
In-Reply-To: <392512@nixpkgs.nixlore.dev>
References: <392512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392512#issuecomment-3023210049
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[C*]  #124  xorg-server             21.1.16 x2 -> 21.1.16
[C.]  #125  xorgproto               2024.1 x2 -> 2024.1
[U.]  #126  xorgxrdp                0.10.2 -> 0.10.4
[U.]  #127  xrdp                    0.10.1 -> 0.10.3
```
xrdp worked fine for my system now from nixpkgs/master, after reboot and reconnect too
Thank you!
