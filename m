From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuicam: init at 0.0.2
Date: Wed, 29 Jan 2025 15:49:43 +0000
Message-ID: <377113.rc1934140229@nixpkgs.nixlore.dev>
In-Reply-To: <377113.rc1933949018@nixpkgs.nixlore.dev>
References: <377113@nixpkgs.nixlore.dev> <377113.rc1933949018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377113#discussion_r1934140229
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuicam/package.nix b/pkgs/by-name/tu/tuicam/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [
> +    udev
> +    opencv
> +  ];
> +
> +  doCheck = false;
> +

What if test need specific hardware (it's a camera tui). Generally, it's better to disable test.
