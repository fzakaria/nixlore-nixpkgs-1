From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5
Date: Fri, 08 Mar 2024 10:27:13 +0000
Message-ID: <294120.rc1517535136@nixpkgs.nixlore.dev>
In-Reply-To: <294120.rc1516858029@nixpkgs.nixlore.dev>
References: <294120@nixpkgs.nixlore.dev> <294120.rc1516858029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294120#discussion_r1517535136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -15,14 +15,8 @@ let
> [...]
>    atLeast221 = lib.versionAtLeast version "2.21pre";
> -  # Major.minor versions unaffected by CVE-2024-27297
> -  unaffectedByFodSandboxEscape = [
> -    "2.3"
> -    "2.18"
> -    "2.19"
> -    "2.20"
> -  ];

Good, then we leave it as it is in my PR. I just wasn't sure if I missed something or this was a bad rebase.
