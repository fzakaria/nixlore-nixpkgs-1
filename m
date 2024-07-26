From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Fri, 26 Jul 2024 22:44:58 +0000
Message-ID: <326623.rc1693660311@nixpkgs.nixlore.dev>
In-Reply-To: <326623.patch.279d00a8f540@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.patch.279d00a8f540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693660311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    # `openvpn3-core` is a submodule.
> +    # TODO: make it into a separate package
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [
> +    ./patches/0001-customizable-asio-path.patch
> +    ./patches/0002-customizable-installation-paths.patch

```suggestion
    ./0001-customizable-asio-path.patch
    ./0002-customizable-installation-paths.patch
```
