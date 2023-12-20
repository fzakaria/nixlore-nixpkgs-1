From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudlogoffline: init at 1.1.4
Date: Wed, 20 Dec 2023 20:33:41 +0000
Message-ID: <270713.rc1433159979@nixpkgs.nixlore.dev>
In-Reply-To: <270713.patch.b8563c796492@nixpkgs.nixlore.dev>
References: <270713@nixpkgs.nixlore.dev> <270713.patch.b8563c796492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270713#discussion_r1433159979
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudlogoffline/package.nix b/pkgs/by-name/cl/cloudlogoffline/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/myzinsky/cloudLogOffline";
> +    license = [ lib.licenses.lgpl3 ];
> +    maintainers = [ lib.maintainers.dblsaiko ];
> +    platforms = lib.platforms.unix;
> +  };

please add meta.mainProgram
