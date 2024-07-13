From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librime-lua: init at 0-unstable-2024-05-19
Date: Sat, 13 Jul 2024 18:53:26 +0000
Message-ID: <326836.rc1676880994@nixpkgs.nixlore.dev>
In-Reply-To: <326836.rc1676835890@nixpkgs.nixlore.dev>
References: <326836@nixpkgs.nixlore.dev> <326836.rc1676835890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326836#discussion_r1676880994
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
> +
> +  meta = {
> +    description = "Extending RIME with Lua scripts";
> +    homepage = "https://github.com/hchunhui/librime-lua";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ linj ];

Sure, feel free to add me as a maintainer.
