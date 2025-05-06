From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_testing.broadcom-sta
Date: Tue, 06 May 2025 07:23:30 +0000
Message-ID: <392949.c2853529286@nixpkgs.nixlore.dev>
In-Reply-To: <392949@nixpkgs.nixlore.dev>
References: <392949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392949#issuecomment-2853529286
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically, I follow the [RPMFusion Repo](https://github.com/rpmfusion/wl-kmod) which collects the patches to make the module work on newer kernels, and they do not have a patch yet for 6.15. Not sure why 6.14.4 is broken either.

As I no longer daily drive the affected hardware, would anyone be interested in co-maintainership? All this involves is sourcing and evaluating patches from the internet, then PRing them to Nixpkgs.
