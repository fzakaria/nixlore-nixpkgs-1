From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Sat, 26 Apr 2025 05:04:24 +0000
Message-ID: <398002.rc2061167899@nixpkgs.nixlore.dev>
In-Reply-To: <398002.rc2060801374@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev> <398002.rc2060801374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002#discussion_r2061167899
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cd2netmd-gui/package.nix b/pkgs/by-name/cd/cd2netmd-gui/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +      terminal = false;
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Transfer audio from CD to NetMD";
> +    license = lib.licenses.gpl3Plus;
> +    homepage = "https://github.com/Jo2003/cd2netmd_gui";

Thank you; added the changelog.
