From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtz: init at 2.7.0-rc7-1.43
Date: Tue, 07 Jan 2025 22:29:18 +0000
Message-ID: <367971.rc1906114950@nixpkgs.nixlore.dev>
In-Reply-To: <367971.rc1905841961@nixpkgs.nixlore.dev>
References: <367971@nixpkgs.nixlore.dev> <367971.rc1905841961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367971#discussion_r1906114950
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    license = lib.licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [
> +      scd31
> +    ];
> +    mainProgram = "wsjtz";
> +  };
> +})

Fixed :3
