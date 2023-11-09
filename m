From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] persepolis: ZHF: fix build and runtime errors on darwin
Date: Thu, 09 Nov 2023 19:50:07 +0000
Message-ID: <266050.rc1388513902@nixpkgs.nixlore.dev>
In-Reply-To: <266050.rc1388350717@nixpkgs.nixlore.dev>
References: <266050@nixpkgs.nixlore.dev> <266050.rc1388350717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266050#discussion_r1388513902
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/0003-Search-PATH-for-aria2c-on-darwin.patch b/pkgs/tools/networking/persepolis/0003-Search-PATH-for-aria2c-on-darwin.patch

There are [attempts on the upstream](https://github.com/persepolisdm/persepolis/pull/936/files), although that one doesn't touch the install dependencies. If you still prefer not to send the patches upstream then please note near `patches` that the software is abandonware. This however is IMO subject to change
