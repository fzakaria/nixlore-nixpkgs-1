From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zammad: 5.1.4 -> 6.1.0
Date: Mon, 04 Dec 2023 11:02:38 +0000
Message-ID: <269469.rc1413711799@nixpkgs.nixlore.dev>
In-Reply-To: <269469.patch.d3fff8b08cb0@nixpkgs.nixlore.dev>
References: <269469@nixpkgs.nixlore.dev> <269469.patch.d3fff8b08cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269469#discussion_r1413711799
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
> @@ -151,6 +161,6 @@ stdenv.mkDerivation {
>      homepage = "https://zammad.org";
>      license = licenses.agpl3Plus;
>      platforms = [ "x86_64-linux" "aarch64-linux" ];
> -    maintainers = with maintainers; [ n0emis garbas taeer ];
> +    maintainers = with maintainers; [ n0emis garbas taeer netali ];

```suggestion
    maintainers = with maintainers; [ n0emis taeer netali ];
```

Would you be so kind and also remove me as a maintainer.
