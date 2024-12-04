From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQemuBinfmtP: don't use pkgsStatic
Date: Wed, 04 Dec 2024 13:16:28 +0000
Message-ID: <341779.rc1869475846@nixpkgs.nixlore.dev>
In-Reply-To: <341779.rc1869318408@nixpkgs.nixlore.dev>
References: <341779@nixpkgs.nixlore.dev> <341779.rc1869318408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341779#discussion_r1869475846
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix
> @@ -5,18 +5,20 @@
>  # The wrapper has to be static so LD_* environment variables
>  # cannot affect the execution of the wrapper itself.

Ah. I didn't realize adding that to buildInputs would create a static binary :+1:
