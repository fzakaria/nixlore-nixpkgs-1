From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsify: init at 2.0.1
Date: Tue, 19 Dec 2023 19:57:22 +0000
Message-ID: <274845.rc1431881439@nixpkgs.nixlore.dev>
In-Reply-To: <274845.patch.b5162bfa84e0@nixpkgs.nixlore.dev>
References: <274845@nixpkgs.nixlore.dev> <274845.patch.b5162bfa84e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274845#discussion_r1431881439
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parsify/package.nix b/pkgs/by-name/pa/parsify/package.nix
> @@ -0,0 +1,26 @@
> +{ lib,
> +appimageTools,
> +fetchurl
> +}:

nitpicky style comment, but someone else'll complain about it even if I don't:

```suggestion
{ lib
, appimageTools
, fetchurl
}:
```
