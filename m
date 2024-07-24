From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Wed, 24 Jul 2024 15:35:03 +0000
Message-ID: <328669.rc1690032211@nixpkgs.nixlore.dev>
In-Reply-To: <328669.patch.3b04bffbd541@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev> <328669.patch.3b04bffbd541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#discussion_r1690032211
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    rev = version;
> +    hash = "sha256-iVJidl1NbgTj5+DiU8MKJy0lMo608cfA2oMcrypLadI=";
> +  };
> +
> +  patches = [
> +    ./remove-frontend-download.patch
> +    ./add-junixsocket.patch
> +  ];

Prefix the patches with numbers, so that they are better viewed in the file manager and GitHub:

```suggestion
  patches = [
    ./0000-remove-frontend-download.patch
    ./0001-add-junixsocket.patch
  ];
```
