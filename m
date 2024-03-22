From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Fri, 22 Mar 2024 23:58:31 +0000
Message-ID: <296950.rc1536415419@nixpkgs.nixlore.dev>
In-Reply-To: <296950.patch.82abe746cf3c@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev> <296950.patch.82abe746cf3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#discussion_r1536415419
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  meta = with lib; {
> +    description = "A bittorrent plugin for VLC";
> +    homepage = "https://github.com/johang/vlc-bittorrent";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.kintrix ];
> +  };
> +}

```suggestion
})
```
