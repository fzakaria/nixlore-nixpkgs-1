From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: init at 2.0.5
Date: Thu, 06 Jun 2024 18:52:25 +0000
Message-ID: <317309.rc1630052902@nixpkgs.nixlore.dev>
In-Reply-To: <317309.rc1630041967@nixpkgs.nixlore.dev>
References: <317309@nixpkgs.nixlore.dev> <317309.rc1630041967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317309#discussion_r1630052902
X-GitHub-Login: cjshearer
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

Wait a second. I remember why I did that. Electron 29 is missing in nixpkgs unstable. I'm not actually sure why. Should I drop it back to 28 or leave it at 30?
