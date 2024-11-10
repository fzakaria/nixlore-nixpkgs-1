From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piano-rs: init at 0.2.0
Date: Sun, 10 Nov 2024 12:12:26 +0000
Message-ID: <336405.rc1835677461@nixpkgs.nixlore.dev>
In-Reply-To: <336405.patch.6977c6b6c48e@nixpkgs.nixlore.dev>
References: <336405@nixpkgs.nixlore.dev> <336405.patch.6977c6b6c48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336405#discussion_r1835677461
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piano-rs/package.nix b/pkgs/by-name/pi/piano-rs/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-qZeH9xXQPIOJ87mvLahnJB3DuEgLX0EAXPvECgxNlq0=";
> +  };
> +
> +  cargoHash = "sha256-vDqfWXeQVEnMWMjhAG/A0afff7dWMoQejDZjcVlYBMQ=";
> +
> +  nativeBuildInputs = [
> +    makeWrapper

`makeBinaryWrapper` is slightly faster to start.

```suggestion
    makeBinaryWrapper
```
