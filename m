From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandbar: init at v0.1
Date: Thu, 18 Apr 2024 14:52:11 +0000
Message-ID: <304029.rc1570920092@nixpkgs.nixlore.dev>
In-Reply-To: <304029.r2009133755@nixpkgs.nixlore.dev>
References: <304029@nixpkgs.nixlore.dev> <304029.r2009133755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304029#discussion_r1570920092
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sandbar/default.nix b/pkgs/applications/misc/sandbar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  wayland-protocols,
> +  wayland-scanner,
> +  wayland
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "sandbar";
> +  version = "v0.1";

```suggestion
  version = "0.1";
```

See https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming

Please also update commit message.
