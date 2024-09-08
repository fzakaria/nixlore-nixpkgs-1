From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 08 Sep 2024 23:20:01 +0000
Message-ID: <330708.rc1749391676@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1694344783@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1694344783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1749391676
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  env = {
> +    SETCAP = "${libcap}/bin/setcap";
> +  };
> +
> +  postPatch =
> +    ''
> +      cp ${./package-lock.json} ${finalAttrs.npmRoot}/package-lock.json
> +      patchShebangs .

Updated.
