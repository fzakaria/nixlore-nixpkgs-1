From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3xrocks: init at 1.3.6-1
Date: Mon, 10 Mar 2025 10:44:51 +0000
Message-ID: <388629.rc1987037876@nixpkgs.nixlore.dev>
In-Reply-To: <388629.patch.d8d5c742db7a@nixpkgs.nixlore.dev>
References: <388629@nixpkgs.nixlore.dev> <388629.patch.d8d5c742db7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388629#discussion_r1987037876
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3xrocks/package.nix b/pkgs/by-name/i3/i3xrocks/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  configurePhase = ''
> +    ./autogen.sh
> +    ./configure --prefix=$out
> +  '';
> +
> +  buildPhase = ''
> +    make
> +  '';

`make` is the default `buildPhase`. It is also not recommended to override phases directly
