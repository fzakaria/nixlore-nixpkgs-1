From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] world-wall-clock: init at 0.1.4
Date: Thu, 20 Feb 2025 14:26:35 +0000
Message-ID: <306171.rc1963667260@nixpkgs.nixlore.dev>
In-Reply-To: <306171.rc1842640205@nixpkgs.nixlore.dev>
References: <306171@nixpkgs.nixlore.dev> <306171.rc1842640205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306171#discussion_r1963667260
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/world-wall-clock/package.nix b/pkgs/by-name/wo/world-wall-clock/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A TUI application that provides a multi-timezone graphical clock in a terminal environment.";
> +    homepage = "https://github.com/ddelabru/world-wall-clock";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ ddelabru ];
> +    platforms = platforms.all;

Applied the suggested change to meta properties.
