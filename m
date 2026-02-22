From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Sun, 22 Feb 2026 07:16:59 +0000
Message-ID: <353890.rc2837280379@nixpkgs.nixlore.dev>
In-Reply-To: <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r2837280379
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,772 @@
> [...]
> +          Example:
> +            [filer.options]
> +            recursive_delete = false
> +            [redis2]
> +            enabled = true
> +            address = "localhost:6379"
> +            password = ""
> +            database = 0

This should be added to the example of the option instead of in the description.
