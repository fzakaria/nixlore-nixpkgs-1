From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Mon, 08 Jul 2024 06:07:52 +0000
Message-ID: <323696.rc1668040772@nixpkgs.nixlore.dev>
In-Reply-To: <323696.patch.194f865bd43c@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.patch.194f865bd43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1668040772
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    copyDesktopItems
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    fontconfig
> +    systemd
> +  ];

You can remove anything also related to GUI here (copyDesktopItems and fontconfig) and then just remember to also remove from imports at the top 🙏
