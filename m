From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: init at 2.0.5
Date: Fri, 07 Jun 2024 11:25:01 +0000
Message-ID: <317309.rc1631062230@nixpkgs.nixlore.dev>
In-Reply-To: <317309.rc1630361272@nixpkgs.nixlore.dev>
References: <317309@nixpkgs.nixlore.dev> <317309.rc1630361272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317309#discussion_r1631062230
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      "Audio"
> +    ];
> +    startupNotify = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    asar
> +    binutils

Yeah, but it must not be in `stdenvNoCC`, since the `ar` command isn't otherwise found.
