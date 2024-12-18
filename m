From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Wed, 18 Dec 2024 18:05:43 +0000
Message-ID: <333545.rc1890643787@nixpkgs.nixlore.dev>
In-Reply-To: <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1890643787
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -0,0 +1,137 @@
> [...]
> +      modelHash = "sha256-4mhQM/ajpwjqTb8jSbEIdtSRrWZEOaMZQXAwcfSRQ/M=";
> +    };
> +  };
> +  currentVersionInfo = latestVersionForNc.${ncVersion};
> +in
> +stdenv.mkDerivation rec {
> +
> +  pname = "nextcloud-app-recognise";

Typo snuck in here:
```
pname = "nextcloud-app-recognize";
```
