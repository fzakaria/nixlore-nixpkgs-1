From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Sat, 14 Sep 2024 16:36:36 +0000
Message-ID: <341831.rc1759763091@nixpkgs.nixlore.dev>
In-Reply-To: <341831.rc1759745813@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev> <341831.rc1759745813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#discussion_r1759763091
X-GitHub-Login: mweinelt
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

The referenced issue sounds a lot like wishful thinking and hoping for a great future, where some kind soul forks and maintains libolm. Or were you referencing something specific in that issue?

I don't think it is reasonable to override knownVulnerabilities, unless the upstream says they are not affected by the issues that affect libolm.
