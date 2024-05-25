From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Laravel: init at 5.8.1
Date: Sat, 25 May 2024 11:23:52 +0000
Message-ID: <314548.rc1614593360@nixpkgs.nixlore.dev>
In-Reply-To: <314548.rc1614558310@nixpkgs.nixlore.dev>
References: <314548@nixpkgs.nixlore.dev> <314548.rc1614558310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314548#discussion_r1614593360
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/laravel/package.nix b/pkgs/by-name/la/laravel/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-LQABZnmKgJ8qkymmSjhjc+x1qZ/tFqFyQbfeGZECxok=";
> +  };
> +
> +  composerLock = ./composer.lock;
> +  vendorHash = "sha256-f18N2qNCUFetCaHaC4X6Benq70x21SVQ3YSs8kovK1g=";
> +
> +  meta = with lib; {

Yeah that's fine.
