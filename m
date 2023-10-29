From: "Stephen-Seo" <Stephen-Seo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Sun, 29 Oct 2023 07:53:14 +0000
Message-ID: <264108.c1784026152@nixpkgs.nixlore.dev>
In-Reply-To: <264108@nixpkgs.nixlore.dev>
References: <264108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264108#issuecomment-1784026152
X-GitHub-Login: Stephen-Seo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> swap is not ram, if your device is oom-ing there's not really a substitute for increasing ram...

So I take it then that building `libarchive` on a Raspberry Pi 3 may not just work then?

EDIT: If I installed AArch64 Raspberry Pi OS on the RPI3, will it have precompiled binaries available or does Nix packager build everything?
