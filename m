From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vban: init at unstable-2024-02-04
Date: Sun, 27 Apr 2025 15:03:42 +0000
Message-ID: <402026.rc2062651344@nixpkgs.nixlore.dev>
In-Reply-To: <402026.patch.d7bb802949a1@nixpkgs.nixlore.dev>
References: <402026@nixpkgs.nixlore.dev> <402026.patch.d7bb802949a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402026#discussion_r2062651344
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vb/vban/package.nix b/pkgs/by-name/vb/vban/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "-DWITH_JACK=${if jackSupport then "ON" else "OFF"}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Linux command-line VBAN tools";
> +    homepage = "https://github.com/quiniouben/vban";
> +    maintainers = with maintainers; [ ch4og ];
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
