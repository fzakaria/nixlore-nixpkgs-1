From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinctui: init at 2.7.1
Date: Wed, 27 Dec 2023 18:46:19 +0000
Message-ID: <276541.rc1437200771@nixpkgs.nixlore.dev>
In-Reply-To: <276541.patch.068d0c8a43cb@nixpkgs.nixlore.dev>
References: <276541@nixpkgs.nixlore.dev> <276541.patch.068d0c8a43cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276541#discussion_r1437200771
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boinctui/package.nix b/pkgs/by-name/bo/boinctui/package.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, expat, ncurses, openssl }:
> +
> +stdenv.mkDerivation {
> +  pname = "boinctui";
> +  version = "2.7.1";

```suggestion
  version = "2.7.1-unstable-2023-12-14";
```
