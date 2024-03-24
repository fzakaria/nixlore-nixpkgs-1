From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkus: init at 3.8.3
Date: Sun, 24 Mar 2024 16:00:25 +0000
Message-ID: <298149.rc1536848464@nixpkgs.nixlore.dev>
In-Reply-To: <298149.patch.ee29fc964db5@nixpkgs.nixlore.dev>
References: <298149@nixpkgs.nixlore.dev> <298149.patch.ee29fc964db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298149#discussion_r1536848464
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
> @@ -0,0 +1,46 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, makeWrapper
> +, jre

```suggestion
, jdk
```
https://github.com/NixOS/nixpkgs/blob/a9a3ea33b666758058d001edcc809b9a2bb3ff44/pkgs/top-level/all-packages.nix#L16299-L16306
