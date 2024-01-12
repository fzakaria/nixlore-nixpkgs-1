From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: init at 0-unstable-2024-01-17
Date: Fri, 12 Jan 2024 22:43:47 +0000
Message-ID: <266339.rc1450990221@nixpkgs.nixlore.dev>
In-Reply-To: <266339.patch.7d758e356c08@nixpkgs.nixlore.dev>
References: <266339@nixpkgs.nixlore.dev> <266339.patch.7d758e356c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266339#discussion_r1450990221
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  justFlags = [
> +    "--set"
> +    "prefix"
> +    (placeholder "out")
> +    "--set"
> +    "xdp_cosmic"
> +    "${xdg-desktop-portal-cosmic}"

```suggestion
    xdg-desktop-portal-cosmic
```

No need to make Nix do more work here with string antiquotation
