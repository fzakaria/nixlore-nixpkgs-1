From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: 120.0.6099.235 -> 126.0.6478.231
Date: Tue, 20 Aug 2024 19:25:12 +0000
Message-ID: <336138.c2299603455@nixpkgs.nixlore.dev>
In-Reply-To: <336138@nixpkgs.nixlore.dev>
References: <336138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336138#issuecomment-2299603455
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium is on 127.0.x for [four weeks](https://github.com/nixos/nixpkgs/commit/bb19f848aed45c5769d148854776e85352d039bf) now and thorium-browser doesn't even have a release for it yet?

The  ungoogle-chromium bump reads:

> This update includes 22 security fixes.
> 
> CVEs:
> CVE-2024-6988 CVE-2024-6989 CVE-2024-6991 CVE-2024-6994 CVE-2024-6995
> CVE-2024-6996 CVE-2024-6997 CVE-2024-6998 CVE-2024-6999 CVE-2024-7000
> CVE-2024-7001 CVE-2024-7003 CVE-2024-7004 CVE-2024-7005

Looking at the [release tags](https://github.com/Alex313031/thorium/tags) it even looks like the upstream of this project, a single person, skipped the 118 and 125 release series entirely.

Do you think it is reasonable to provide such a fork in the first place?
