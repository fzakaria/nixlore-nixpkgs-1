From: "thtrf" <thtrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Wed, 04 Jun 2025 16:49:51 +0000
Message-ID: <413357.rc2127039413@nixpkgs.nixlore.dev>
In-Reply-To: <413357.patch.b33e2df22a19@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev> <413357.patch.b33e2df22a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#discussion_r2127039413
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  libadwaita,
> +  pango,
> +  blueprint-compiler,
> +  desktop-file-utils,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "packet";
> +  version = "0.3.2";

```suggestion
  version = "0.3.4";
```

We should use the latest version as it has fixed an issue with the display of the connection state.
