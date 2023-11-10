From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: init at v1.000
Date: Fri, 10 Nov 2023 02:53:04 +0000
Message-ID: <266552.rc1388815750@nixpkgs.nixlore.dev>
In-Reply-To: <266552.patch.53512ccb2ea1@nixpkgs.nixlore.dev>
References: <266552@nixpkgs.nixlore.dev> <266552.patch.53512ccb2ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266552#discussion_r1388815750
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/monaspace/default.nix b/pkgs/data/fonts/monaspace/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Monaspace";
> +    longDescription = "An innovative superfamily of fonts for code.";
> +    homepage = "https://monaspace.githubnext.com/";
> +    license = licenses.ofl;
> +    platforms = platforms.all;
> +    maintainers = [];

If you are not interested in keeping this package, I  can adopt it.

```suggestion
    maintainers = with  maintainers; [ AndersonTorres ];
```
