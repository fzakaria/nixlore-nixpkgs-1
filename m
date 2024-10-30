From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.0.8
Date: Wed, 30 Oct 2024 14:00:06 +0000
Message-ID: <349198.rc1822704974@nixpkgs.nixlore.dev>
In-Reply-To: <349198.patch.258dd6eaa66c@nixpkgs.nixlore.dev>
References: <349198@nixpkgs.nixlore.dev> <349198.patch.258dd6eaa66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349198#discussion_r1822704974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-lpmd/package.nix b/pkgs/by-name/in/intel-lpmd/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      efficient CPUs and disable the rest, and restore the system from Low Power
> +      Mode by activating all CPUs.
> +    '';
> +
> +    platforms = platforms.linux;
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ frontear ];
> +

There shouldn't be an empty lines here.
