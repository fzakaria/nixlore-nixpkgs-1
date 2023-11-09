From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] persepolis: ZHF: fix build and runtime errors on darwin
Date: Thu, 09 Nov 2023 19:21:53 +0000
Message-ID: <266050.rc1388485711@nixpkgs.nixlore.dev>
In-Reply-To: <266050.rc1388350717@nixpkgs.nixlore.dev>
References: <266050@nixpkgs.nixlore.dev> <266050.rc1388350717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266050#discussion_r1388485711
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/0003-Search-PATH-for-aria2c-on-darwin.patch b/pkgs/tools/networking/persepolis/0003-Search-PATH-for-aria2c-on-darwin.patch

No patch can be upstreamed, unfortunately. The program is abandonware at this point.
It might be an option to fork it, put the patches in the fork and fetch from the fork instead, but that's a bit of overkill right now as I wanted to just make it work for the purposes of ZHF.
