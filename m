From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubedock: init at 0.14.1
Date: Sun, 19 Nov 2023 20:17:43 +0000
Message-ID: <268352.rc1398487681@nixpkgs.nixlore.dev>
In-Reply-To: <268352.rc1398443919@nixpkgs.nixlore.dev>
References: <268352@nixpkgs.nixlore.dev> <268352.rc1398443919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268352#discussion_r1398487681
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubedock/default.nix b/pkgs/development/tools/kubedock/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-4X4v40c4J5SPwj53Zk+j+A9k0RkHGwqz128E+FnLr1c=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/joyrex2001/kubedock/internal/config.Build=${gitref}"

Option 1 is also fine, if you add adequate reasoning in comments.
