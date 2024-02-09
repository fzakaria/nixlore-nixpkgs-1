From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waylyrics: unstable-2023-05-14 -> 0.2.4
Date: Fri, 09 Feb 2024 13:42:41 +0000
Message-ID: <287475.rc1484332793@nixpkgs.nixlore.dev>
In-Reply-To: <287475.patch.7b1506bb9b7e@nixpkgs.nixlore.dev>
References: <287475@nixpkgs.nixlore.dev> <287475.patch.7b1506bb9b7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287475#discussion_r1484332793
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/waylyrics/default.nix b/pkgs/applications/audio/waylyrics/default.nix
> @@ -1,59 +1,57 @@
> [...]
> -    description = "On screen lyrics for Wayland with NetEase Music source";
> +    description = "On screen lyrics for Wayland with QQ and NetEase Music source";
>      homepage = "https://github.com/poly000/waylyrics";
> -    license = licenses.mit;
> -    maintainers = [ maintainers.shadowrz ];
> +    license = with licenses; [ mit cc-by-40 ];
> +    maintainers = with maintainers; [ shadowrz aleksana ];
>      platforms = platforms.linux;

Where are the Wayland dependencies?
