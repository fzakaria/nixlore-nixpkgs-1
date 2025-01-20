From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fum: init at 0.4.3
Date: Mon, 20 Jan 2025 22:55:10 +0000
Message-ID: <375329.rc1922896790@nixpkgs.nixlore.dev>
In-Reply-To: <375329.rc1922730335@nixpkgs.nixlore.dev>
References: <375329@nixpkgs.nixlore.dev> <375329.rc1922730335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375329#discussion_r1922896790
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fum/package.nix b/pkgs/by-name/fu/fum/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Fully ricable tui-based music client";
> +    homepage = "https://github.com/qxb3/fum";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ linuxmobile ];
> +    platforms = lib.platforms.linux;

FreeBSD and MacOS does have d-bus support. Not sure how pervasive it is. Maybe its better left as linux.
