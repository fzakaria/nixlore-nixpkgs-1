From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] (deprecated) cosmic-player: init at unstable-2024-03-13
Date: Fri, 26 Jul 2024 13:28:14 +0000
Message-ID: <330167.rc1693063383@nixpkgs.nixlore.dev>
In-Reply-To: <330167.patch.b3e691689bbf@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev> <330167.patch.b3e691689bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167#discussion_r1693063383
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +          xorg.libXi
> +          wayland
> +          libxkbcommon
> +        ]
> +      }
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
[Avoid `with lib;`](https://github.com/NixOS/nixpkgs/issues/208242)
