From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celluloid: add youtubeSupport
Date: Thu, 14 Mar 2024 11:02:03 +0000
Message-ID: <295818.rc1524650829@nixpkgs.nixlore.dev>
In-Reply-To: <295818.patch.f181a5dec76c@nixpkgs.nixlore.dev>
References: <295818@nixpkgs.nixlore.dev> <295818.patch.f181a5dec76c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295818#discussion_r1524650829
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celluloid/package.nix b/pkgs/by-name/ce/celluloid/package.nix
> @@ -15,6 +15,10 @@
>  , pkg-config
>  , python3
>  , wrapGAppsHook4
> +, yt-dlp
> +# when true, this allows celluloid to download
> +# and play youtube URLs via `yt-dlp`

```suggestion
```

Unneeded comment.
