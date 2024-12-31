From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bms-to-osu: init at 2.5-unstable-2025-01-14
Date: Tue, 31 Dec 2024 22:51:18 +0000
Message-ID: <366957.rc1900286617@nixpkgs.nixlore.dev>
In-Reply-To: <366957.patch.6d0fcc327556@nixpkgs.nixlore.dev>
References: <366957@nixpkgs.nixlore.dev> <366957.patch.6d0fcc327556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366957#discussion_r1900286617
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bms-to-osu/package.nix b/pkgs/by-name/bm/bms-to-osu/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  patches = [
> +    # fix cannot find ffmpeg in unix systems
> +    (fetchurl {
> +      url = "https://github.com/QingQiz/BmsToOsu/commit/715e3ff61d9ff22463dc4672410702348d690cb1.patch";
> +      hash = "sha256-kI0DUQqqhYrdtVBsvcucDOG2IEgVgRQbw76OnjARU4c=";
> +    })

No longer needed since the PR was merged.
