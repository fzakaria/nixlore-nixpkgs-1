From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQemuBinfmtP: don't use pkgsStatic
Date: Wed, 04 Dec 2024 11:40:05 +0000
Message-ID: <341779.rc1869318408@nixpkgs.nixlore.dev>
In-Reply-To: <341779.patch.d6a973321806@nixpkgs.nixlore.dev>
References: <341779@nixpkgs.nixlore.dev> <341779.patch.d6a973321806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341779#discussion_r1869318408
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix
> @@ -5,18 +5,20 @@
>  # The wrapper has to be static so LD_* environment variables
>  # cannot affect the execution of the wrapper itself.

Please check whether this comment is still applicable.
