From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stardust-xr-kiara: init at 0-unstable-2024-07-07
Date: Mon, 28 Oct 2024 21:53:54 +0000
Message-ID: <324404.rc1819818802@nixpkgs.nixlore.dev>
In-Reply-To: <324404.patch.80458ba97944@nixpkgs.nixlore.dev>
References: <324404@nixpkgs.nixlore.dev> <324404.patch.80458ba97944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324404#discussion_r1819818802
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardust-xr-kiara/package.nix b/pkgs/by-name/st/stardust-xr-kiara/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      "stardust-xr-0.14.1" = "sha256-fmRb46s0Ec8wnoerBh4JCv1WKz2of1YW+YGwy0Gr/yQ=";
> +      "stardust-xr-molecules-0.29.0" = "sha256-sXwzrh052DCo7Jj1waebqKVmX8J9VRj5DpeUcGq3W2k=";
> +    };
> +  };
> +  nativeBuildInputs = [
> +    cmake
> +    makeWrapper
> +    pkg-config

```suggestion
    makeWrapper
```
