From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: avoid expensive mypy builds on configuration changes
Date: Mon, 29 Apr 2024 12:19:50 +0000
Message-ID: <306339.c2082585017@nixpkgs.nixlore.dev>
In-Reply-To: <306339@nixpkgs.nixlore.dev>
References: <306339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306339#issuecomment-2082585017
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92
Hi! I have something strange with package name, maybe after this commit:
```
[A.]  #8  x95gq7vjlzrp2k67n95mgs37by7v1aa8-systemd-boot  <none>
Removed packages:
[R.]  #1  systemd-boot  <none>
```
