From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glsl_analyzer: init at 1.4.5
Date: Sat, 27 Apr 2024 12:44:20 +0000
Message-ID: <295076.rc1581825256@nixpkgs.nixlore.dev>
In-Reply-To: <295076.patch.54de37bbe620@nixpkgs.nixlore.dev>
References: <295076@nixpkgs.nixlore.dev> <295076.patch.54de37bbe620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295076#discussion_r1581825256
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glsl_analyzer/package.nix b/pkgs/by-name/gl/glsl_analyzer/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "glsl_analyzer";
> +    rev = "da890897ef5c4b1e6328cd614ed1808f00a0d351"; # Specific commit needed for Zig 12 compatibility
> +    hash = "sha256-aRXDRdgj+VMxX79sXEdvLgFevH0cBj87ywdWgxgkMCk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    zig_0_12.hook
> +    gitMinimal

```suggestion
```

Not needed anymore?
