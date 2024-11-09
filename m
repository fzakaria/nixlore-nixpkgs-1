From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Sat, 09 Nov 2024 23:17:44 +0000
Message-ID: <349149.rc1835543902@nixpkgs.nixlore.dev>
In-Reply-To: <349149.rc1835521706@nixpkgs.nixlore.dev>
References: <349149@nixpkgs.nixlore.dev> <349149.rc1835521706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149#discussion_r1835543902
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  yq-go,
> +  settings ? { },
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dashy-ui";
> +  # This is like 3.1.1 but the latest working yarn.lock.
> +  # All other changes are for docs with the exception of 768d746cbfcf365c58ad1194c5ccc74c14f3ed3a, which simply adds no-referrer meta tag
> +  version = "3.1.1-unstable-2024-07-1";

Ah yes - I'll fix that when I'm back on my laptop.
