From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: init at 0.2.1
Date: Thu, 17 Apr 2025 07:36:45 +0000
Message-ID: <396518.rc2048411300@nixpkgs.nixlore.dev>
In-Reply-To: <396518.patch.6655ee4f8a2b@nixpkgs.nixlore.dev>
References: <396518@nixpkgs.nixlore.dev> <396518.patch.6655ee4f8a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396518#discussion_r2048411300
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "connorslade";
> +    repo = "mslicer";
> +    rev = finalAttrs.version;
> +    hash = "sha256-x46k1O7EqXMEwNATG4b7zHIYaMDVveRiq/Z5KPih0Fo=";
> +  };
> +
> +  cargoHash = "sha256-mRbEwxR6bMkybxe7H1dX4Qa1elGiw/lSSz9sSTtp1zw=";
> +  useFetchCargoVendor = true;

```suggestion
```

It's by default
