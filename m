From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] supergfxctl-plasmoid: init at 2.0.0
Date: Thu, 30 May 2024 19:51:02 +0000
Message-ID: <315196.rc1621356758@nixpkgs.nixlore.dev>
In-Reply-To: <315196.patch.83a2e102fc2b@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev> <315196.patch.83a2e102fc2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196#discussion_r1621356758
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/supergfxctl-plasmoid/default.nix b/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    rev = "v2.0.0";
> +    sha256 = "1c9s3mab6p8bbanc1b5ypb5rjl5n9ma32814ra1amdpxa1n6cwwv";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    kdePackages.extra-cmake-modules
> +    gcc

This is not needed (already included in stdenv).
```suggestion
```
