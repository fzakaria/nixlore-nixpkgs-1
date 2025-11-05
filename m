From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallrizz: init at 1.4.0
Date: Wed, 05 Nov 2025 18:23:09 +0000
Message-ID: <418368.rc2495654635@nixpkgs.nixlore.dev>
In-Reply-To: <418368.patch.69096c375232@nixpkgs.nixlore.dev>
References: <418368@nixpkgs.nixlore.dev> <418368.patch.69096c375232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418368#discussion_r2495654635
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wallrizz/package.nix b/pkgs/by-name/wa/wallrizz/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    owner = "5hubham5ingh";
> +    repo = "WallRizz";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-v3dulDrbvAvwgeDlDt7um2qmZOkBkd5alaq8hyfgGfQ=";
> +  };
> +
> +  buildInputs = [
> +    quickjs

you've edited `quickjs-ng` recipe, but using the original `quickjs` here, are these changes connected?
