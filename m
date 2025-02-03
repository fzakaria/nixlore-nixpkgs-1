From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build from source
Date: Mon, 03 Feb 2025 17:31:13 +0000
Message-ID: <369346.rc1939772131@nixpkgs.nixlore.dev>
In-Reply-To: <369346.rc1920710955@nixpkgs.nixlore.dev>
References: <369346@nixpkgs.nixlore.dev> <369346.rc1920710955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369346#discussion_r1939772131
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -1,40 +1,118 @@
> [...]
> +      desktopName = "Anytype";
> +      comment = description;
> +      categories = [
> +        "Utility"
> +        "Office"
> +        "Calendar"
> +        "ProjectManagement"
> +      ];

These are taken from the [upstream entry](https://github.com/anyproto/anytype-ts/blob/e65998ee87875a70f3ec4e6c17ed984cc6870964/package.json#L706).
