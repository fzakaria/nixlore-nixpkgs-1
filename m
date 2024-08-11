From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] melonDS: Update for recent upstream changes
Date: Sun, 11 Aug 2024 14:07:09 +0000
Message-ID: <333827.rc1712994357@nixpkgs.nixlore.dev>
In-Reply-To: <333827.patch.665e0551c83a@nixpkgs.nixlore.dev>
References: <333827@nixpkgs.nixlore.dev> <333827.patch.665e0551c83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333827#discussion_r1712994357
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
> @@ -3,6 +3,7 @@
>    SDL2,
>    cmake,
>    extra-cmake-modules,
> +  enet,

```suggestion
   enet,
   extra-cmake-modules,
```

ascii-betical ordering
