From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpb: init at 1.11.1
Date: Tue, 12 Nov 2024 10:04:25 +0000
Message-ID: <354821.rc1837818215@nixpkgs.nixlore.dev>
In-Reply-To: <354821.rc1837803219@nixpkgs.nixlore.dev>
References: <354821@nixpkgs.nixlore.dev> <354821.rc1837803219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354821#discussion_r1837818215
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpb/package.nix b/pkgs/by-name/mp/mpb/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    description = "MIT Photonic-Bands: computation of photonic band structures in periodic media";
> +    homepage = "https://mpb.readthedocs.io/en/latest/";
> +    license = licenses.gpl2Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [
> +      sheepforce
> +    ];
> +  };

Yes, that would be nice.  These nested `with`s are legacy construction that we are trying to clean up.
