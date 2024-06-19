From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Wed, 19 Jun 2024 22:17:04 +0000
Message-ID: <298641.c2179518249@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2179518249
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small fix for cups plugin #319032 without `cups.dev` the plugin will not be built even if the option `ENABLE_PLUGIN_CUPS` is enabled

https://github.com/NixOS/nixpkgs/blob/a987a20ea01a7b9bea6704a6601008029945059b/pkgs/tools/system/netdata/default.nix#L44-L45
