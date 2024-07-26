From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qmplay2: 24.04.07 -> 24.06.16
Date: Fri, 26 Jul 2024 12:22:28 +0000
Message-ID: <321056.rc1692986003@nixpkgs.nixlore.dev>
In-Reply-To: <321056.rc1692621015@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev> <321056.rc1692621015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056#discussion_r1692986003
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    qt5.qttools
> +  ];
> +
> +  strictDeps = true;
> +
> +  # Because we think it is better to use only lowercase letters!
> +  # But sometimes we come across case-insensitive filesystems...
> +  postFixup = ''

A long decade ago I thought it was not an installation thing.
