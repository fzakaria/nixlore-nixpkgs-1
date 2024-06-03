From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddnet 18.1 -> 18.2 (plus one patch to workaround a libcurl problem)
Date: Mon, 03 Jun 2024 16:25:51 +0000
Message-ID: <309360.c2145640408@nixpkgs.nixlore.dev>
In-Reply-To: <309360@nixpkgs.nixlore.dev>
References: <309360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309360#issuecomment-2145640408
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is in nixos-unstable AFAICT: you can track it [here](https://nixpk.gs/pr-tracker.html?pr=306633) and check that the patch is [there](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/networking/curl/8.7.1-compression-fix.patch).
