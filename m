From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] rogauracore: init at 1.6.0
Date: Mon, 03 Jun 2024 12:28:16 +0000
Message-ID: <278570.rc1624373398@nixpkgs.nixlore.dev>
In-Reply-To: <278570.patch.9ae81ddf1fb6@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev> <278570.patch.9ae81ddf1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570#discussion_r1624373398
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rogauracore/package.nix b/pkgs/by-name/ro/rogauracore/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Linux-compatible open-source libusb implementation similar to the ROG Aura Core software";
> +    homepage = "https://github.com/wroberts/rogauracore";
> +    maintainers = with maintainers; [ truebad0ur ];
> +    licenses = licenses.mit;
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Linux-compatible open-source libusb implementation similar to the ROG Aura Core software";
    homepage = "https://github.com/wroberts/rogauracore";
    maintainers = with lib.maintainers; [ truebad0ur ];
    licenses = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
```
