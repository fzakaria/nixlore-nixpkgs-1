From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeditor: 2.8.1 -> 2.8.3; iconConvtools: expand to unix platforms
Date: Thu, 16 Jan 2025 13:53:35 +0000
Message-ID: <365883.rc1918596439@nixpkgs.nixlore.dev>
In-Reply-To: <365883.rc1918519337@nixpkgs.nixlore.dev>
References: <365883@nixpkgs.nixlore.dev> <365883.rc1918519337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365883#discussion_r1918596439
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skeditor/update.sh b/pkgs/by-name/sk/skeditor/update.sh

> I wonder if you could not simply go for a single commit...

This suggestion was not specifically about the UI bug, but it feels like those changes could have been put in a single-commit regardless. Both solutions are perfectly fine to me though.

Nevertheless, the package seems failing currently.
```
Failed to restore /private/tmp/nix-build-skeditor-2.8.3.drv-0/source/SkEditor/SkEditor.csproj (in 102 ms).
```
