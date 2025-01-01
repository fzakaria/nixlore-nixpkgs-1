From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Wed, 01 Jan 2025 13:43:12 +0000
Message-ID: <366067.rc1900401378@nixpkgs.nixlore.dev>
In-Reply-To: <366067.rc1900286499@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.rc1900286499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1900401378
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/am2rlauncher/dotnet-8-upgrade.patch b/pkgs/by-name/am/am2rlauncher/dotnet-8-upgrade.patch

Thanks for making the upstream PR!

The patch currently applies to (pretty much) version 2.3.0 which is over 1 year old, so we can keep it for now. If upstream releases a new version, we should remove the patch. Alternatively we can update to an unstable commit from main if you think its safe.
