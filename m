From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-tui: init at v1.0.5
Date: Sat, 18 Jan 2025 19:09:51 +0000
Message-ID: <374176.rc1921135547@nixpkgs.nixlore.dev>
In-Reply-To: <374176.patch.264c9db86d74@nixpkgs.nixlore.dev>
References: <374176@nixpkgs.nixlore.dev> <374176.patch.264c9db86d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374176#discussion_r1921135547
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = version;
> +    hash = "sha256-dME3oM3k5TGjN8S/93Crt3vw8+KjZWivkVzg+eqwfe4=";
> +  };
> +
> +  cargoHash = "sha256-hogGwkaNDE4yPYgmmG9wfDPlNTUaVqlJzCW31lrX6Ic=";
> +
> +  meta = {
> +    description = "tui music client for jellyfin";

```suggestion
    description = "TUI music client for Jellyfin";
```
The message should start with a capital letter, and the acronym should use all capital letters.

Furthermore, would it make sense to use the short description from the upstream repo instead of a custom one?
