From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Sat, 14 Sep 2024 18:18:59 +0000
Message-ID: <341831.rc1759786078@nixpkgs.nixlore.dev>
In-Reply-To: <341831.rc1759745813@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev> <341831.rc1759745813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#discussion_r1759786078
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nheko/package.nix b/pkgs/by-name/nh/nheko/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +      curl
> +      kdsingleapplication
> +      libevent
> +      libsecret
> +      lmdb
> +      mtxclient
> +      nlohmann_json
> +      # See discussion at https://github.com/Nheko-Reborn/nheko/issues/1786

For context and with extensive discussion: https://github.com/NixOS/nixpkgs/pull/334638
