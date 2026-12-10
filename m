From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Thu, 10 Dec 2026 18:15:37 +0000
Message-ID: <596440.rc4877010824@nixpkgs.nixlore.dev>
In-Reply-To: <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4877010824
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210181537.tsz1tHCNGVoIZ1TeEjl8VaTSxISFBlVUhk-1IfQPxPk@z>

> diff --git a/pkgs/by-name/li/lichii/package.nix b/pkgs/by-name/li/lichii/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    xbyak
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "CPMUTIL_FORCE_SYSTEM" true)
> +
> +    (lib.cmakeBool "ENABLE_RESHADE" false)

A comment with explanation what it is and why it's disabled would be appreciated
