From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Sat, 14 Sep 2024 18:15:15 +0000
Message-ID: <341831.rc1759785606@nixpkgs.nixlore.dev>
In-Reply-To: <341831.rc1759745813@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev> <341831.rc1759745813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#discussion_r1759785606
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

To be clear: it was the express and specific intent to show this advisory to people using Matrix clients that rely on this library with known weaknesses and an upstream expressing that there will be no maintenance or fixes and that the library should not be used. The display of it to users of those clients is the point, not an unintended side effect. Nothing is broken about keeping users informed and the ability to override the warning and the choice to leave that decision to end users is deliberate.
