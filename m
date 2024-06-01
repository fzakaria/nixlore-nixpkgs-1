From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wideriver: init at 1.1.0
Date: Sat, 01 Jun 2024 08:10:43 +0000
Message-ID: <311935.rc1623174952@nixpkgs.nixlore.dev>
In-Reply-To: <311935.patch.4697088fc0c3@nixpkgs.nixlore.dev>
References: <311935@nixpkgs.nixlore.dev> <311935.patch.4697088fc0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311935#discussion_r1623174952
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wideriver/package.nix b/pkgs/by-name/wi/wideriver/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    wayland-scanner

Should be in `nativeBuildInputs`?
