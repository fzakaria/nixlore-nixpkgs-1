From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Sat, 14 Sep 2024 14:38:46 +0000
Message-ID: <341831.rc1759745813@nixpkgs.nixlore.dev>
In-Reply-To: <341831.patch.4312e5a93c75@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev> <341831.patch.4312e5a93c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#discussion_r1759745813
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

If I read this correctly, the author considers the entire issue to not be a big issue.
This contradicts the decision we took, i.e. marking `olm` as insecure.

I'm not sure if we want to revert this on a per-package basis given on what upstream's opinion on the olm topic is.

cc @emilazy @NixOS/security for opinions.
