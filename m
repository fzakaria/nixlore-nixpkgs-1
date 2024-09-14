From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Sat, 14 Sep 2024 20:43:23 +0000
Message-ID: <341831.rc1759811450@nixpkgs.nixlore.dev>
In-Reply-To: <341831.rc1759745813@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev> <341831.rc1759745813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#discussion_r1759811450
X-GitHub-Login: Ma27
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

> you need to know that your chat uses a protocol called Matrix, that Matrix uses an end-to-end encryption thing called olm, and you need to know that a side-channel is a bad thing

If you're that much of a non-technical user, you shouldn't `nixos-rebuild switch` a system.
