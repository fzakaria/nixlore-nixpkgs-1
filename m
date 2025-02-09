From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 6.1.0 -> 6.1.1
Date: Sun, 09 Feb 2025 15:23:10 +0000
Message-ID: <380594.rc1948131809@nixpkgs.nixlore.dev>
In-Reply-To: <380594.patch.1dbd3b650964@nixpkgs.nixlore.dev>
References: <380594@nixpkgs.nixlore.dev> <380594.patch.1dbd3b650964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380594#discussion_r1948131809
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
> @@ -14,16 +14,17 @@
>    seatd,
>    wayland,
>    glibc,
> +  nix-update-script,

```suggestion
```
