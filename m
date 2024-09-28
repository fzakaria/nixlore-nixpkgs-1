From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 20:27:47 +0000
Message-ID: <345171.rc1779750491@nixpkgs.nixlore.dev>
In-Reply-To: <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779750491
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/packages.nix b/pkgs/applications/virtualization/xen/packages.nix
> @@ -36,7 +41,10 @@ rec {
>      inherit (slim) meta;

We can add `python3 = unpinnedPython` here to build standalone slim xen with latest python too
