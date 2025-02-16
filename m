From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lomiri.lomiri-calendar-app: init at 1.1.2
Date: Sun, 16 Feb 2025 13:28:11 +0000
Message-ID: <366949.rc1957326813@nixpkgs.nixlore.dev>
In-Reply-To: <366949.patch.30b29a8ae266@nixpkgs.nixlore.dev>
References: <366949@nixpkgs.nixlore.dev> <366949.patch.30b29a8ae266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366949#discussion_r1957326813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiodata/default.nix b/pkgs/development/libraries/libiodata/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  dontWrapQtApps = true;
> +
> +  postConfigure = ''
> +    make qmake_all
> +  '';
> +
> +  env.IODATA_VERSION = "${finalAttrs.version}";

```suggestion
  env.IODATA_VERSION = finalAttrs.version;
```
