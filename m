From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpdevil 1.11.1 -> plattenalbum 2.0.1
Date: Tue, 16 Apr 2024 11:09:18 +0000
Message-ID: <298658.rc1567169834@nixpkgs.nixlore.dev>
In-Reply-To: <298658.patch.dd535df3aab6@nixpkgs.nixlore.dev>
References: <298658@nixpkgs.nixlore.dev> <298658.patch.dd535df3aab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298658#discussion_r1567169834
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plattenalbum/package.nix b/pkgs/by-name/pl/plattenalbum/package.nix
> @@ -1,33 +1,57 @@
> [...]
> +    glib
> +    libnotify
>    ];
>  
>    propagatedBuildInputs = with python3Packages; [
> -    beautifulsoup4 distutils-extra mpd2 notify-py pygobject3 requests
> +    beautifulsoup4
> +    distutils-extra

`distutils-extra` is not used by plattenalbum anymore.

Please remove the dependency on `distutils-extra`
