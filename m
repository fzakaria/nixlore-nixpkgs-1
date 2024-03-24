From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Sun, 24 Mar 2024 19:17:24 +0000
Message-ID: <296950.rc1536890159@nixpkgs.nixlore.dev>
In-Reply-To: <296950.rc1536877132@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev> <296950.rc1536877132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#discussion_r1536890159
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    libvlc
> +    openssl
> +  ];
> +
> +  strictDeps = true;
> +
> +  postFixup = ''
> +    # It's a library, should not have a desktop file

Oh, thanks for pointing that out. Makes a lot of sense. Will fix tomorrow.
