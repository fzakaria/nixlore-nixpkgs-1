From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: init at 2.0.5
Date: Thu, 06 Jun 2024 18:53:40 +0000
Message-ID: <317309.rc1630054426@nixpkgs.nixlore.dev>
In-Reply-To: <317309.rc1630041967@nixpkgs.nixlore.dev>
References: <317309@nixpkgs.nixlore.dev> <317309.rc1630041967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317309#discussion_r1630054426
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    ];
> +    startupNotify = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    asar
> +    binutils
> +    electron_30

~~It should be fine either way.~~ Leave at 30, it works. Issues with 30 only occurred when actually building against 30. Since we're using Debian binaries compiled with 29 we should be good.
