From: "sjamaan" <sjamaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.librem-ec-acpi: init
Date: Tue, 14 Jan 2025 08:46:51 +0000
Message-ID: <352070.c2589333730@nixpkgs.nixlore.dev>
In-Reply-To: <352070@nixpkgs.nixlore.dev>
References: <352070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352070#issuecomment-2589333730
X-GitHub-Login: sjamaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...huh, `nixpkgs-review pr 352070` is now reporting "Nothing to be built." I think that must be a lie, given, for example, `linuxPackages_latest.librem-ec-acpi` exists with this code but not without it.
> 
> Nonetheless, I am still getting build failures when I try to build `linuxPackages_latest.librem-ec-acpi`.

I noticed there's [an upstream MR](https://source.puri.sm/nicole.faerber/librem-ec-acpi-dkms/-/merge_requests/2) which addresses a build failure on Linux 6.10.3. Is this the error you see?
