From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] persepolis: ZHF: fix build and runtime errors on darwin
Date: Thu, 09 Nov 2023 17:37:32 +0000
Message-ID: <266050.rc1388354730@nixpkgs.nixlore.dev>
In-Reply-To: <266050.patch.89f023360caa@nixpkgs.nixlore.dev>
References: <266050@nixpkgs.nixlore.dev> <266050.patch.89f023360caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266050#discussion_r1388354730
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/0001-Allow-building-on-darwin.patch b/pkgs/tools/networking/persepolis/0001-Allow-building-on-darwin.patch

This patch as two concerns: (1) allow building, and (2) including manpages and xdg desktop files which nixpkgs then translates. A comment or renaming to indicate this is appreciated.
