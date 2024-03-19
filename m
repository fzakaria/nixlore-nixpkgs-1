From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Tue, 19 Mar 2024 11:32:10 +0000
Message-ID: <296950.rc1530186256@nixpkgs.nixlore.dev>
In-Reply-To: <296950.patch.82abe746cf3c@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev> <296950.patch.82abe746cf3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#discussion_r1530186256
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    libtool
> +    libtorrent-rasterbar
> +    libvlc
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "A bittorrent plugin for VLC.";

See the [`meta` attributes documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes):

```suggestion
    description = "A bittorrent plugin for VLC";
```
