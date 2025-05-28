From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xow_dongle-firmware: install and use extra firmware blob, linuxPackages.xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Wed, 28 May 2025 11:38:28 +0000
Message-ID: <400938.c2915985036@nixpkgs.nixlore.dev>
In-Reply-To: <400938@nixpkgs.nixlore.dev>
References: <400938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400938#issuecomment-2915985036
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes is very hard to overrideAttr, please move xoe_dongle fetchurls inside mkDerviation and use finalAttrs to access their values if needed.

Agree. I've moved them into the mkDerivation and squashed some of the commits together. Let me know what you think
