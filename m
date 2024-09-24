From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbld: init at 0.44.1
Date: Tue, 24 Sep 2024 03:06:54 +0000
Message-ID: <344057.rc1772497274@nixpkgs.nixlore.dev>
In-Reply-To: <344057.patch.eeaae0fe8aad@nixpkgs.nixlore.dev>
References: <344057@nixpkgs.nixlore.dev> <344057.patch.eeaae0fe8aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344057#discussion_r1772497274
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbld/package.nix b/pkgs/by-name/kb/kbld/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-sEzCA32r3nSY1hT1r4EPPWsF9Kgn0rXnaAKlatFjZIo=";
> +  };
> +
> +  vendorHash = null;
> +
> +  subPackages = [ "cmd/kbld" ];
> +
> +  CGO_ENABLED = "0";

```suggestion
  CGO_ENABLED = 0;

```
