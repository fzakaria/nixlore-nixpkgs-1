From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.22.0
Date: Sat, 09 Aug 2025 21:32:09 +0000
Message-ID: <383690.rc2264984885@nixpkgs.nixlore.dev>
In-Reply-To: <383690.patch.7defb628c72b@nixpkgs.nixlore.dev>
References: <383690@nixpkgs.nixlore.dev> <383690.patch.7defb628c72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383690#discussion_r2264984885
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +      exec = "foxglove-studio";
> +      icon = "foxglove-studio";
> +      genericName = "Foxglove Studio";
> +      desktopName = "Foxglove Studio";
> +    })
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
with lib; is outdate
