From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cassette: init at 0.2.0
Date: Thu, 11 Jul 2024 01:58:24 +0000
Message-ID: <326213.rc1673291131@nixpkgs.nixlore.dev>
In-Reply-To: <326213.patch.c917ea43eb2b@nixpkgs.nixlore.dev>
References: <326213@nixpkgs.nixlore.dev> <326213.patch.c917ea43eb2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326213#discussion_r1673291131
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cassette/package.nix b/pkgs/by-name/ca/cassette/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "GTK4/Adwaita application that allows you to use Yandex Music service on Linux operating systems";
> +    homepage = "https://github.com/Rirusha/Cassette";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ averyanalex ];
> +    platforms = platforms.linux;

```suggestion
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ averyanalex ];
    platforms = lib.platforms.linux;
```
