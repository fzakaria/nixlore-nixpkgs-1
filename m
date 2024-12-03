From: "BeaudanBrown" <BeaudanBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luna-base: init at 1.0.0
Date: Tue, 03 Dec 2024 01:12:29 +0000
Message-ID: <360984.rc1866840952@nixpkgs.nixlore.dev>
In-Reply-To: <360984.patch.9a4e56a6bd01@nixpkgs.nixlore.dev>
References: <360984@nixpkgs.nixlore.dev> <360984.patch.9a4e56a6bd01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360984#discussion_r1866840952
X-GitHub-Login: BeaudanBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luna-base/package.nix b/pkgs/by-name/lu/luna-base/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p "$out/lib"
> +    cp *.a *.so *.o "$out/lib" 2>/dev/null || true
> +  '';
> +
> +  meta = {
> +    description = "The luna library is designed to support large-scale objective studies of sleep";
> +    homepage = "https://zzz.bwh.harvard.edu/luna";
> +    license = lib.licenses.gpl3Only;

Thanks, is there a reference somewhere to understand which license is appropriate?
