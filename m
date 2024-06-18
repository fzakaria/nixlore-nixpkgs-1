From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.3.2 -> 0.3.3
Date: Tue, 18 Jun 2024 05:43:07 +0000
Message-ID: <320206.rc1643836988@nixpkgs.nixlore.dev>
In-Reply-To: <320206.rc1641784920@nixpkgs.nixlore.dev>
References: <320206@nixpkgs.nixlore.dev> <320206.rc1641784920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320206#discussion_r1643836988
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
> @@ -15,14 +15,14 @@
>  , wayland-protocols
>  , wlroots_0_17
>  , xwayland
> -, zig_0_12
> +, zig_0_13

What about the packages in `by-name`? They are not imported in `all-packages`.

Genuinely curious.
