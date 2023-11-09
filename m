From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] persepolis: ZHF: fix build and runtime errors on darwin
Date: Thu, 09 Nov 2023 19:25:54 +0000
Message-ID: <266050.rc1388489505@nixpkgs.nixlore.dev>
In-Reply-To: <266050.rc1388354730@nixpkgs.nixlore.dev>
References: <266050@nixpkgs.nixlore.dev> <266050.rc1388354730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266050#discussion_r1388489505
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/0001-Allow-building-on-darwin.patch b/pkgs/tools/networking/persepolis/0001-Allow-building-on-darwin.patch

Ah, that's just a side-effect of fixing the build. If `DATA_FILES` is not defined, the build fails.
You think it's worth commenting on anyway?
