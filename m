From: "d4rkstar" <d4rkstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sat, 15 Jun 2024 15:57:43 +0000
Message-ID: <316731.rc1641267491@nixpkgs.nixlore.dev>
In-Reply-To: <316731.rc1641266021@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.rc1641266021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1641267491
X-GitHub-Login: d4rkstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  passthru.tests = {
> +    simple = callPackage ./tests.nix { inherit pname version; };
> +  };
> +
> +  meta = {
> +    homepage = "https://nuvolaris.io/";
> +    description = "Nuvolaris Almighty CLI tool";

Yes: that sounds better!
