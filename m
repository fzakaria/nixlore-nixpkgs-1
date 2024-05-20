From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: init at 0.7.1
Date: Mon, 20 May 2024 14:24:21 +0000
Message-ID: <311433.rc1606851286@nixpkgs.nixlore.dev>
In-Reply-To: <311433.rc1606760383@nixpkgs.nixlore.dev>
References: <311433@nixpkgs.nixlore.dev> <311433.rc1606760383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311433#discussion_r1606851286
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-716d7T4nbs/dDS4KVGTADCpLO31U8iq6hDVD+c7Ks1I=";
> +  };
> +
> +  meta = {
> +    description = "Rust implementation of NearbyShare/QuickShare from Android for Linux";
> +    homepage = "https://github.com/Martichou/rquickshare";
> +    changelog = "https://github.com/Martichou/rquickshare/blob/v${version}/CHANGELOG.md";
> +    license = lib.licenses.agpl3Plus;

It needs to replace `Exec=r-quick-share` with `Exec=rquickshare` in the desktop entry
