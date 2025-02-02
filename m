From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-hass-agent: init at 11.1.2
Date: Sun, 02 Feb 2025 19:34:01 +0000
Message-ID: <374215.rc1938561650@nixpkgs.nixlore.dev>
In-Reply-To: <374215.patch.3fae2f4a2797@nixpkgs.nixlore.dev>
References: <374215@nixpkgs.nixlore.dev> <374215.patch.3fae2f4a2797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374215#discussion_r1938561650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-hass-agent/package.nix b/pkgs/by-name/go/go-hass-agent/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +            >&2 echo "Unknown command: $@"
> +            exit 1
> +        fi
> +      '';
> +    in
> +    [
> +      pkg-config
> +      gcc

```suggestion
```
that comes from stdenv
