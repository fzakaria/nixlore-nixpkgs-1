From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: init at 0.7.1
Date: Tue, 21 May 2024 12:40:08 +0000
Message-ID: <311593.rc1608257987@nixpkgs.nixlore.dev>
In-Reply-To: <311593.rc1605764195@nixpkgs.nixlore.dev>
References: <311593@nixpkgs.nixlore.dev> <311593.rc1605764195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311593#discussion_r1608257987
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +    hash = "sha256-716d7T4nbs/dDS4KVGTADCpLO31U8iq6hDVD+c7Ks1I=";
> +  };
> +  # extraPkgs = pkgs: with pkgs; [ ]; # no extra packages required
> +  meta = with lib; {
> +    description = "A Quickshare client in Rust";
> +    homepage = "https://github.com/Martichou/rquickshare";
> +    changelog = "https://github.com/Martichou/rquickshare/blob/master/CHANGELOG.md#071-2024-05-01"; # edit anker with each release
> +    license = licenses.gpl3;

`gpl3` is unclear whether or not it allows later versions. Use `gpl3Only` or `gpl3Plus` instead. According to the author, we should use `gpl3Plus`.
