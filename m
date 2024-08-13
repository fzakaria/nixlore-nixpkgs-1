From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: move to package by name
Date: Tue, 13 Aug 2024 14:36:36 +0000
Message-ID: <334396.rc1715414168@nixpkgs.nixlore.dev>
In-Reply-To: <334396.patch.3f7a7124b8f4@nixpkgs.nixlore.dev>
References: <334396@nixpkgs.nixlore.dev> <334396.patch.3f7a7124b8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334396#discussion_r1715414168
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26878,8 +26878,7 @@ with pkgs;
>  
>    ocf-resource-agents = callPackage ../os-specific/linux/ocf-resource-agents { };
>  
> -  open-vm-tools = callPackage ../applications/virtualization/open-vm-tools { };
> -  open-vm-tools-headless = open-vm-tools.override { withX = false; };

There is no need to delete this line.
