From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-black-colors: init at 0-unstable-2020-12-17
Date: Mon, 29 Jan 2024 06:49:09 +0000
Message-ID: <284580.rc1469140479@nixpkgs.nixlore.dev>
In-Reply-To: <284580.patch.c2e3bdf541bc@nixpkgs.nixlore.dev>
References: <284580@nixpkgs.nixlore.dev> <284580.patch.c2e3bdf541bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284580#discussion_r1469140479
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-black-colors/package.nix b/pkgs/by-name/ma/material-black-colors/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Material Black Colors icons";
> +    homepage = "https://github.com/rtlewis88/rtl88-Themes/tree/material-black-COLORS";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.all;
> +    license = licenses.gpl3Plus;

According to the readme, some of the icons are under MIT

```suggestion
    license = with licenses; [ gpl3Plus mit ];
```
