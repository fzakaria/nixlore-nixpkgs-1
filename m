From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 10:58:55 +0000
Message-ID: <285660.rc1475898614@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1475485219@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1475485219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475898614
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    extension = "tar.gz";
> +    url = "https://www.xp-pen.com/download/file.html?id=1936&pid=990&ext=gz";
> +    hash = "sha256-A/dv6DpelH0NHjlGj32tKv37S+9q3F8cYByiYlMuqLg=";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  buildInputs = [ qt5.full libusb libGL ];

Riiight, sorry, it was late, missed that
