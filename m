From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsshub: init at 0-unstable-2024-07-08
Date: Thu, 11 Jul 2024 07:24:29 +0000
Message-ID: <325798.rc1673535725@nixpkgs.nixlore.dev>
In-Reply-To: <325798.patch.4c07a740f431@nixpkgs.nixlore.dev>
References: <325798@nixpkgs.nixlore.dev> <325798.patch.4c07a740f431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325798#discussion_r1673535725
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    owner = "DIYgod";
> +    repo = "RSSHub";
> +    rev = "6a29ca395191e745f991b9a0643a2fa9a66c8730";
> +    hash = "sha256-K7qNPF1vdqhNEjWcysnj20Qaltu3rnhi1bVnIEOTiuk=";
> +  };
> +
> +  patches = [
> +    (substitute {

Use `substituteAll` like

https://github.com/NixOS/nixpkgs/blob/feb2849fdeb70028c70d73b848214b00d324a497/pkgs/by-name/li/librum/package.nix#L27-L31

This seems not in documentation, I'll update it later
