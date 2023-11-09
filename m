From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {rad,son,baz,lid,read,recycl}arr: add mainProgram
Date: Thu, 09 Nov 2023 18:23:50 +0000
Message-ID: <266472.rc1388419218@nixpkgs.nixlore.dev>
In-Reply-To: <266472.patch.5c0c6d2abac2@nixpkgs.nixlore.dev>
References: <266472@nixpkgs.nixlore.dev> <266472.patch.5c0c6d2abac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266472#discussion_r1388419218
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/radarr/default.nix b/pkgs/servers/radarr/default.nix
> @@ -52,6 +52,7 @@ in stdenv.mkDerivation rec {
>      changelog = "https://github.com/Radarr/Radarr/releases/tag/v${version}";
>      license = licenses.gpl3Only;
>      maintainers = with maintainers; [ edwtjo purcell ];
> +    mainProgramm = "Radarr";

```suggestion
    mainProgram = "Radarr";
```
