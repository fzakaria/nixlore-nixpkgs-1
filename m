From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xnconvert: init at v1.105.0
Date: Thu, 12 Jun 2025 23:28:20 +0000
Message-ID: <416273.rc2143815296@nixpkgs.nixlore.dev>
In-Reply-To: <416273.patch.ecc4bf8acb59@nixpkgs.nixlore.dev>
References: <416273@nixpkgs.nixlore.dev> <416273.patch.ecc4bf8acb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416273#discussion_r2143815296
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xn/xnconvert/package.nix b/pkgs/by-name/xn/xnconvert/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      comment = "A fast, powerful and free cross-platform batch image converter.";
> +      categories = [ "Graphics" ];
> +    }
> +  );
> +in
> +appimageTools.wrapType2 rec {
> +  pname = "xnconvert";
> +  version = "1.105.0";

Not blocking (purely a style choice), but you may move the version to the let-in block to remove the `rec` entirely! (Fell free to mark it has resolved)
