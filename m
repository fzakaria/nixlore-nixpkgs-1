From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] persepolis: ZHF: fix build and runtime errors on darwin
Date: Thu, 09 Nov 2023 17:34:29 +0000
Message-ID: <266050.rc1388350717@nixpkgs.nixlore.dev>
In-Reply-To: <266050.patch.89f023360caa@nixpkgs.nixlore.dev>
References: <266050@nixpkgs.nixlore.dev> <266050.patch.89f023360caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266050#discussion_r1388350717
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/0003-Search-PATH-for-aria2c-on-darwin.patch b/pkgs/tools/networking/persepolis/0003-Search-PATH-for-aria2c-on-darwin.patch

This patch could be upstreamed and fetched with a bit more work. I think adding a check with `shutil.which` is the way to go.
