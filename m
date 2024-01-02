From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldwarden: init at 0.2.7
Date: Tue, 02 Jan 2024 23:21:12 +0000
Message-ID: <278362.rc1439940569@nixpkgs.nixlore.dev>
In-Reply-To: <278362.patch.5f58599e5915@nixpkgs.nixlore.dev>
References: <278362@nixpkgs.nixlore.dev> <278362.patch.5f58599e5915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278362#discussion_r1439940569
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldwarden/package.nix b/pkgs/by-name/go/goldwarden/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-OXJovoJ2+YIMqzoG6J2LlxUC5DMZRAdEl+ZEv6PDXlI=";
> +  };
> +
> +  vendorHash = "sha256-1Px60+f23qoP5eEOUC3WG5vKJYjbD3bPOrDyBpXlMT0=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  nativeBuildInputs = [makeWrapper];

```suggestion
  nativeBuildInputs = [makeBinaryWrapper];
```
preferred when possible, per nixpkgs manual
